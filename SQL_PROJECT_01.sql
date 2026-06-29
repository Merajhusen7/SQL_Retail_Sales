
--SQL Retail Sales Analysis -- p1
CREATE DATABASE sql_project_p2;

--create table
DROP TABLE IF EXISTS retail__sales;
CREATE TABLE retail__sales
			(
			transactions_id	INT PRIMARY KEY,
			sale_date DATE,	
			sale_time TIME,	
			customer_id INT,
			gender	VARCHAR(15),
			age	INT,
			category VARCHAR(15),	
			quantiy	INT,
			price_per_unit	FLOAT,
			cogs	FLOAT,
			total_sale	FLOAT		
			
			);

SELECT * FROM retail__sales
LIMIT 10

SELECT COUNT(*)
FROM retail__sales

--data cleaning

SELECT * FROM retail__sales
WHERE transactions_id IS NULL

SELECT * FROM retail__sales
WHERE transactions_id IS NULL
     OR 
      sale_date IS NULL
	  OR
	  sale_time IS NULL
	  OR
	  customer_id IS NULL
	  OR
	  gender IS NULL
	  OR
	  age IS NULL
	  OR
	  category IS NULL
	  OR
	  quantiy IS NULL
	  OR
	  price_per_unit IS NULL
	  OR
	  cogs IS NULL
	  OR
	  total_sale IS NULL;

	  _____

	  DELETE FROM retail__sales
	  WHERE 
		 transactions_id IS NULL
	     OR 
	      sale_date IS NULL
		  OR
		  sale_time IS NULL
		  OR
		  customer_id IS NULL
		  OR
		  gender IS NULL
		  OR
		  age IS NULL
		  OR
		  category IS NULL
		  OR
		  quantiy IS NULL
		  OR
		  price_per_unit IS NULL
		  OR
		  cogs IS NULL
		  OR
		  total_sale IS NULL;

--DATA EXPLORATION

--How many sales we have
SELECT COUNT(*) AS  total_sale
FROM retail__sales

--How many unique customers we have

SELECT COUNT(DISTINCT customer_id) AS  total_customer
FROM retail__sales

--How many unique category we have
SELECT count(DISTINCT category) as category
FROM retail__sales

SELECT DISTINCT category as category
FROM retail__sales


--Data Analysis and Busness Key Problems and Amsweers

--Q.1: Write a SQL query to retrieve all columnns for sales made on '2022-11-05'

SELECT * 
FROM retail__sales
WHERE sale_date = '2022-11-05'


--Q2: Write a SQL query to retrieve all transactions where the categroy is is 'clothing' and the quantity sold is more then 10 in the month of Nov-2022?

SELECT *
FROM retail__sales
WHERE category = 'Clothing'
      AND quantiy >= 4
	  AND TO_CHAR(sale_date, 'YYYY-MM') = ('2022-11')


--Q.3: Writ ea SQL query to calculate the total sales (total_sale) for each category.

SELECT category AS Category, SUM(total_sale) as total_sales
FROM retail__sales
GROUP BY category  




--Q.4: Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category?

SELECT ROUND(AVG(age),2) AS average_age
FROM retail__sales
WHERE category = 'Beauty'

--Q.5:Write a SQL query to find all transactions where the total_sale is greater than 1000.

SELECT *
FROM retail__sales
WHERE total_sale > 1000;



--Q.6: Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.

SELECT gender AS Gender, category AS Category,  COUNT(transactions_id) as tran_num
FROM retail__sales
GROUP BY gender, category


--Q.7:Write a SQL query to calcuate the average of sales for each month. find out best selling month in a year?
SELECT 
    year,
	month,
	avg_sale
FROM
				(
				SELECT 
			      EXTRACT(YEAR FROM sale_date) AS year,
				  EXTRACT(MONTH FROM sale_date) AS month,
				  (AVG(total_sale) AS avg_sale
				  RANK() OVER(PARTITION BY EXTRACT(YEAR FROM sale_date) ORDER BY AVG(total_sale) DESC) as rank
				
				)

	  
FROM retail__sales
GROUP BY 1, 2
)as t1
WHERE rank = 1


--Q.8:Write a  SQL query to find out top 5 customers based on the highest total sales

SELECT customer_id, SUM(total_sale) as total_sale 
FROM retail__sales
GROUP BY customer_id 
ORDER BY total_sale DESC
LIMIT 5;




--Q.9:Write a  SQL query to find the number of unique customers who purchased items from each category.



SELECT DISTINCT COUNT(customer_id) as Unique_Customer, category as Category
FROM retail__sales
GROUP BY category


--Q.10:Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon  Between 12 & 17, Evening >17)


WITH hourly_sale
AS
(
SELECT *
     CASE
		  WHEN EXTRACT (HOUR FROM sale_time) < 12 THEN 'Morning'
		  WHEN EXTRACT (HOUR FROM sale_time) BETWEEN 12 AND 17THEN 'Afternoon'
		  ELSE 'Evening'
	 END as shift
FROM retail_sales
)
SELECT
  shift,
  COUNT(*) AS total_orders
FROM hourly_sale
GROUP BY shift
	 









	  


