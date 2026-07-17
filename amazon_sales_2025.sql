

SELECT *
FROM amazon_sales_2025


/*	Identifying the NULLS, Duplicates, Blanks and Negatives 
	Cleaning the Data */

/* Identifying NULLS */
SELECT *
FROM amazon_sales_2025
WHERE Order_ID IS NULL
OR Date IS NULL
OR Customer_ID IS NULL
OR Product_Category IS NULL
OR Product_Name IS NULL
OR Quantity IS NULL
OR Unit_Price_INR IS NULL
OR Total_Sales_INR IS NULL
OR Payment_Method IS NULL
OR Delivery_Status IS NULL
OR Review_Rating IS NULL
OR Review_Text IS NULL
OR State IS NULL
OR Country IS NULL


	/* Identifying Blanks and Negative Values */

SELECT *
FROM amazon_sales_2025
WHERE Order_ID = ' '
OR Date = ' '
OR Customer_ID = ' '
OR Product_Category = ' '
OR Product_Name = ' '
OR Quantity = ' '
OR Unit_Price_INR = ' '
OR Total_Sales_INR = ' '
OR Payment_Method = ' '
OR Delivery_Status = ' '
OR Review_Rating = ' '
OR Review_Text = ' '
OR State = ' '
OR Country = ' '


SELECT *
FROM amazon_sales_2025
WHERE Quantity < 0
OR Unit_Price_INR < 0
OR Total_Sales_INR < 0


	/* Checking Distinct Values to check duplicates or errors */

SELECT DISTINCT Product_Category
FROM amazon_sales_2025;
SELECT DISTINCT Delivery_Status
FROM amazon_sales_2025;
SELECT DISTINCT Payment_Method
FROM amazon_sales_2025;
SELECT DISTINCT Review_Rating
FROM amazon_sales_2025;
SELECT DISTINCT Country
FROM amazon_sales_2025;


	/* Checking Duplicates in primary key */

SELECT Order_ID , COUNT(Order_ID)
FROM amazon_sales_2025
GROUP BY Order_ID
HAVING COUNT(Order_ID)>1

	/* Triming the extra space */
UPDATE amazon_sales_2025
SET Review_Text = TRIM(Review_Text);

UPDATE amazon_sales_2025
SET Product_Name = TRIM(Product_Name);


/* Checking the Outliers */

SELECT TOP 10 ROUND(Unit_Price_INR,0)
FROM amazon_sales_2025
ORDER BY Unit_Price_INR DESC

SELECT TOP 10 ROUND(Unit_Price_INR,0)
FROM amazon_sales_2025
ORDER BY Unit_Price_INR ASC


SELECT TOP 10 ROUND(Total_Sales_INR,0)
FROM amazon_sales_2025
ORDER BY Total_Sales_INR ASC

SELECT TOP 10 ROUND(Total_Sales_INR,0)
FROM amazon_sales_2025
ORDER BY Total_Sales_INR DESC


SELECT *
FROM amazon_sales_2025



/* Amazon Diwali Sales 2025 Data Analysis */


/* Total Sales, Total Quantity, Total Customer */

SELECT ROUND(SUM(Total_Sales_INR),0) AS Total_Sales, SUM(Quantity) AS Total_Quantity, COUNT(DISTINCT Customer_ID) AS Total_customer
FROM amazon_sales_2025


/* Top 10 States by Total Sales */

SELECT TOP 10 State, ROUND(SUM(Total_Sales_INR),0)
FROM amazon_sales_2025
GROUP BY State
ORDER BY SUM(Total_Sales_INR) DESC


/* Bottom 10 States by Total Sales */

SELECT TOP 10 State, ROUND(SUM(Total_Sales_INR),0)
FROM amazon_sales_2025
GROUP BY State
ORDER BY SUM(Total_Sales_INR) ASC


/* Top 10 Product Category by Total Sales */

SELECT Product_Category, ROUND(SUM(Total_Sales_INR),0)
FROM amazon_sales_2025
GROUP BY Product_Category
ORDER BY SUM(Total_Sales_INR) DESC


/* Quantity sold of each Product Category */

SELECT
    Product_Category, SUM(Quantity) AS Quantity
FROM amazon_sales_2025
GROUP BY Product_Category
ORDER BY SUM(Quantity)


/* Number of different rating given to each Product Category */

SELECT
    Product_Category,
    ROUND(SUM(Total_Sales_INR), 0) AS Total_Sales,
    COUNT(CASE WHEN Review_Rating = 5 THEN 1 END) AS Five_Star_Reviews,
	COUNT(CASE WHEN Review_Rating = 4 THEN 1 END) AS Four_Star_Reviews,
	COUNT(CASE WHEN Review_Rating = 3 THEN 1 END) AS Three_Star_Reviews,
	COUNT(CASE WHEN Review_Rating = 2 THEN 1 END) AS Two_Star_Reviews,
	COUNT(CASE WHEN Review_Rating = 1 THEN 1 END) AS One_Star_Reviews
FROM amazon_sales_2025
GROUP BY Product_Category
ORDER BY Five_Star_Reviews DESC;


/* Total Sales each Payment Method had */

SELECT Payment_Method, ROUND(SUM(Total_Sales_INR),0) AS Total_Sales
FROM amazon_sales_2025
GROUP BY Payment_Method
ORDER BY ROUND(SUM(Total_Sales_INR),0) DESC; 


/* Count of Maximum of each Review Rating by States */

WITH CTE AS
(
    SELECT
        Review_Rating,
        State,
        COUNT(*) AS Crr,
        ROW_NUMBER() OVER
        (
            PARTITION BY Review_Rating
            ORDER BY COUNT(*) DESC
        ) AS rn
    FROM amazon_sales_2025
    GROUP BY Review_Rating, State
)

SELECT
    Review_Rating,
    State,
    Crr
FROM CTE
WHERE rn = 1;


/* Total Number Of Customer in each State and Number of Five Star rating given */

SELECT  State, COUNT(Customer_ID) AS Num_of_Customer, 
        COUNT(CASE WHEN Review_Rating = 5 THEN 1 END ) AS Num_of_FiveStarRate,
        ROUND(1.0* COUNT(Customer_ID)/COUNT(CASE WHEN Review_Rating = 5 THEN 1 END ),2) AS Ratio
FROM amazon_sales_2025
GROUP BY State


/* Number of Product in each Product Category */

SELECT Product_Category, COUNT(Product_Name) AS Num_Of_Product, SUM(Quantity) AS Quantity,  ROUND(SUM(Total_Sales_INR),0) AS Total_Sales_INR
FROM amazon_sales_2025
GROUP BY Product_Category

SELECT *
FROM amazon_sales_2025

