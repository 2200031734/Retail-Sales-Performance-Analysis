/*
  PROJECT: RETAIL SALES PERFORMANCE ANALYSIS
  DATABASE: retail_portfolio
  TABLE: online_retail

  OBJECTIVE:
  Analyse retail transactions to understand sales performance,
  product trends, customer behaviour and cancellations.

  TOOLS: MySQL, Power BI
  DATASET: 14,520 sample records
*/


USE retail_portfolio;


/*============================================================
  SECTION 1: DATASET OVERVIEW
============================================================*/


----------------------- Overall Dataset Summary----------------------------

-- the overall size and coverage of the dataset?
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT InvoiceNo) AS total_invoices,
    COUNT(DISTINCT CustomerID) AS unique_customers,
    COUNT(DISTINCT StockCode) AS unique_products,
    COUNT(DISTINCT Country) AS countries_covered
FROM online_retail;


/*============================================================
  SECTION 2: DATA QUALITY ASSESSMENT
============================================================*/


-------------------- Missing Value Analysis----------------------------

-- Any missing values in important columns?
SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN InvoiceNo IS NULL THEN 1 ELSE 0 END) AS missing_invoice,
    SUM(CASE WHEN Description IS NULL THEN 1 ELSE 0 END) AS missing_description,
    SUM(CASE WHEN CustomerID IS NULL THEN 1 ELSE 0 END) AS missing_customer_id,
    SUM(CASE WHEN InvoiceDate IS NULL THEN 1 ELSE 0 END) AS missing_invoice_date,
    SUM(CASE WHEN UnitPrice IS NULL THEN 1 ELSE 0 END) AS missing_unit_price
FROM online_retail;


-------------------- Transaction Data Distribution-----------------

-- How transaction records distributed between completed and cancelled transactions?
SELECT
    `Transaction Status`,
    COUNT(*) AS total_records,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM online_retail),
        2
    ) AS percentage
FROM online_retail
GROUP BY `Transaction Status`
ORDER BY total_records DESC;


-------------------- Duplicate Transaction Records--------------------------

-- Any duplicate transaction records in the dataset
SELECT
    InvoiceNo,
    StockCode,
    InvoiceDate,
    COUNT(*) AS duplicate_count
FROM online_retail
GROUP BY
    InvoiceNo,
    StockCode,
    InvoiceDate
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;


----------------- Invalid Quantity and Unit Price----------------------

-- Are there records with zero or negative quantities or unit prices?
SELECT
    COUNT(CASE WHEN Quantity <= 0 THEN 1 END) AS invalid_quantity,
    COUNT(CASE WHEN UnitPrice <= 0 THEN 1 END) AS invalid_unit_price
FROM online_retail;


-------------------- Revenue Validation-------------------------

-- Do calculated revenue values match Quantity multiplied by UnitPrice?
SELECT
    COUNT(*) AS total_records,
    SUM(
        CASE
            WHEN ABS(Revenue - (Quantity * UnitPrice)) > 0.01
            THEN 1
            ELSE 0
        END
    ) AS revenue_mismatches
FROM online_retail;


/*============================================================
  SECTION 3: SALES PERFORMANCE ANALYSIS
============================================================*/

-------------------- Overall Sales Performance--------------------------

-- What are the total revenue, completed orders and average order value?
SELECT
    ROUND(SUM(Revenue), 2) AS total_revenue,
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    ROUND(
        SUM(Revenue) / COUNT(DISTINCT InvoiceNo), 2
    ) AS average_order_value
FROM online_retail
WHERE `Transaction Status` = 'Completed';

-------------------- Monthly Sales Performance------------------------

-- How does revenue change month by month?
SELECT
    DATE_FORMAT(InvoiceDate, '%Y-%m') AS sales_month,
    ROUND(SUM(Revenue), 2) AS monthly_revenue,
    COUNT(DISTINCT InvoiceNo) AS total_orders
FROM online_retail
WHERE `Transaction Status` = 'Completed'
GROUP BY DATE_FORMAT(InvoiceDate, '%Y-%m')
ORDER BY sales_month;


-------------------- Daily Sales Performance----------------------

-- Which dates recorded the highest sales revenue?
SELECT
    DATE(InvoiceDate) AS sales_date,
    ROUND(SUM(Revenue), 2) AS daily_revenue,
    COUNT(DISTINCT InvoiceNo) AS total_orders
FROM online_retail
WHERE `Transaction Status` = 'Completed'
GROUP BY DATE(InvoiceDate)
ORDER BY daily_revenue DESC
LIMIT 10;


-------------------- Average Items per Order----------------------------

-- How many items are purchased on average per order?
SELECT
    ROUND(
        SUM(Quantity) / COUNT(DISTINCT InvoiceNo), 2
    ) AS average_items_per_order
FROM online_retail
WHERE `Transaction Status` = 'Completed';


/*============================================================
  SECTION 4: PRODUCT PERFORMANCE ANALYSIS
============================================================*/


-------------------- Top Products by Revenue------------------------

-- Which products generate the highest revenue?
SELECT
    StockCode,
    MAX(Description) AS product_name,
    ROUND(SUM(Revenue), 2) AS total_revenue,
    SUM(Quantity) AS units_sold
FROM online_retail
WHERE `Transaction Status` = 'Completed'
GROUP BY StockCode
ORDER BY total_revenue DESC
LIMIT 10;


-------------------- Top Products by Quantity-------------------------
   
-- Which products have the highest sales volume?
SELECT
    StockCode,
    MAX(Description) AS product_name,
    SUM(Quantity) AS units_sold
FROM online_retail
WHERE `Transaction Status` = 'Completed'
GROUP BY StockCode
ORDER BY units_sold DESC
LIMIT 10;


-------------------- Product Revenue Contribution-------------------------

-- What percentage of total revenue each product contribute?
SELECT
    StockCode,
    MAX(Description) AS product_name,
    ROUND(SUM(Revenue), 2) AS product_revenue,
    ROUND(
        SUM(Revenue) * 100.0 /
        (
            SELECT SUM(Revenue)
            FROM online_retail
            WHERE `Transaction Status` = 'Completed'
        ),
        2
    ) AS revenue_percentage
FROM online_retail
WHERE `Transaction Status` = 'Completed'
GROUP BY StockCode
ORDER BY product_revenue DESC
LIMIT 10;


/*============================================================
  SECTION 5: COUNTRY-WISE SALES ANALYSIS
============================================================*/


-------------------- Country-wise Revenue-------------------------

-- countries that generate the highest revenue
SELECT
    Country,
    ROUND(SUM(Revenue), 2) AS total_revenue,
    COUNT(DISTINCT InvoiceNo) AS total_orders
FROM online_retail
WHERE `Transaction Status` = 'Completed'
GROUP BY Country
ORDER BY total_revenue DESC;


----------------------- Country-wise Customer Distribution-------------------------

-- unique customers that are represented in each country
SELECT
    Country,
    COUNT(DISTINCT CustomerID) AS unique_customers
FROM online_retail
WHERE `Transaction Status` = 'Completed'
GROUP BY Country
ORDER BY unique_customers DESC;


/*============================================================
  SECTION 6: CUSTOMER ANALYSIS
============================================================*/


----------------------- Top Customers by Revenue--------------------------

-- customers who contributed the highest revenue
SELECT
    CustomerID,
    ROUND(SUM(Revenue), 2) AS total_revenue,
    COUNT(DISTINCT InvoiceNo) AS total_orders
FROM online_retail
WHERE `Transaction Status` = 'Completed'
  AND CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY total_revenue DESC
LIMIT 10;


----------------------- Repeat Customer Analysis-------------------------

-- customers who placed more than one order
SELECT
    COUNT(*) AS repeat_customers
FROM (
    SELECT
        CustomerID
    FROM online_retail
    WHERE `Transaction Status` = 'Completed'
      AND CustomerID IS NOT NULL
    GROUP BY CustomerID
    HAVING COUNT(DISTINCT InvoiceNo) > 1
) AS customer_orders;


/*============================================================
  SECTION 7: CANCELLATION ANALYSIS
============================================================*/


-------------------------- Cancellation Rate-------------------------

-- percentage of distinct invoices are cancelled?
SELECT
    COUNT(DISTINCT CASE
        WHEN `Transaction Status` = 'Cancelled'
        THEN InvoiceNo
    END) AS cancelled_invoices,
    COUNT(DISTINCT InvoiceNo) AS total_invoices,
    ROUND(
        COUNT(DISTINCT CASE
            WHEN `Transaction Status` = 'Cancelled'
            THEN InvoiceNo
        END) * 100.0 /
        COUNT(DISTINCT InvoiceNo),
        2
    ) AS cancellation_rate
FROM online_retail;


----------------------- Product-wise Cancellations------------------------

-- products that have the highest cancelled quantities?
SELECT
    StockCode,
    MAX(Description) AS product_name,
    SUM(ABS(Quantity)) AS cancelled_quantity
FROM online_retail
WHERE `Transaction Status` = 'Cancelled'
GROUP BY StockCode
ORDER BY cancelled_quantity DESC
LIMIT 10;
