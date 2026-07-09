-- =====================================================
-- T2 : THE POWER OF JOINS & AOV
-- =====================================================

-- -----------------------------------------------------
-- Query 1:
-- Top 5 Product Names by Total Revenue
-- -----------------------------------------------------

SELECT 
    p.Product_Name,
    SUM(f.Revenue_Net) AS Total_Revenue
FROM Fact_Sales f
INNER JOIN Dim_Product p
ON f.Product_ID = p.Product_ID
GROUP BY p.Product_Name
ORDER BY Total_Revenue DESC
LIMIT 5;



-- -----------------------------------------------------
-- Query 2:
-- Top 10 Cities by Average Order Value (AOV)
-- -----------------------------------------------------

SELECT 
    s.Store_City,
    AVG(f.Revenue_Net) AS Average_Order_Value
FROM Fact_Sales f
INNER JOIN Dim_Product p
ON f.Product_ID = p.Product_ID
INNER JOIN Dim_Store s
ON f.Store_ID = s.Store_ID
WHERE p.Product_Category = 'Apparel'
GROUP BY s.Store_City
ORDER BY Average_Order_Value DESC
LIMIT 10;



-- =====================================================
-- T3 : REGIONAL PERFORMANCE & WINDOW FUNCTIONS
-- =====================================================

-- -----------------------------------------------------
-- Query 1:
-- Total Revenue per Region
-- -----------------------------------------------------

SELECT 
    s.Region,
    SUM(f.Revenue_Net) AS Total_Revenue
FROM Fact_Sales f
INNER JOIN Dim_Store s
ON f.Store_ID = s.Store_ID
GROUP BY s.Region
ORDER BY Total_Revenue DESC;



-- -----------------------------------------------------
-- Query 2:
-- Average Order Value per Store City
-- -----------------------------------------------------

SELECT 
    s.Store_City,
    AVG(f.Revenue_Net) AS Avg_Order_Value
FROM Fact_Sales f
INNER JOIN Dim_Store s
ON f.Store_ID = s.Store_ID
GROUP BY s.Store_City
ORDER BY Avg_Order_Value DESC;



-- -----------------------------------------------------
-- Query 3:
-- Total Transactions per Region
-- -----------------------------------------------------

SELECT 
    s.Region,
    COUNT(f.Order_ID) AS Total_Transactions
FROM Fact_Sales f
INNER JOIN Dim_Store s
ON f.Store_ID = s.Store_ID
GROUP BY s.Region
ORDER BY Total_Transactions DESC;



-- -----------------------------------------------------
-- Query 4:
-- Rank Stores within Each Region by Sales
-- -----------------------------------------------------

SELECT
    s.Region,
    s.Store_City,
    SUM(f.Revenue_Net) AS Total_Sales,

    RANK() OVER (
        PARTITION BY s.Region
        ORDER BY SUM(f.Revenue_Net) DESC
    ) AS Store_Rank

FROM Fact_Sales f
INNER JOIN Dim_Store s
ON f.Store_ID = s.Store_ID

GROUP BY s.Region, s.Store_City;