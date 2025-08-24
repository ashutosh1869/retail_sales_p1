DROP TABLE IF EXISTS retail_sales;
CREATE TABLE retail_sales(
	transactions_id INT PRIMARY KEY,
	sale_date DATE,
	sale_time TIME,
	customer_id INT,
	gender VARCHAR(15),
	age INT,
	category VARCHAR(15),
	quantiy INT,
	price_per_unit FLOAT,
	cogs FLOAT,
	total_sale FLOAT
);

SELECT * FROM retail_sales
SELECT * FROM retail_sales
WHERE
	quantiy is null OR
	gender is null OR
	age is null OR
	category is null OR
	sale_time is null OR
	sale_date is null OR
	price_per_unit is null OR
	cogs is null OR
	total_sale is null

DELETE FROM  retail_sales
WHERE
	quantiy is null OR
	gender is null OR
	age is null OR
	category is null OR
	sale_time is null OR
	sale_date is null OR
	price_per_unit is null OR
	cogs is null OR
	total_sale is null


-- how many sales we have?
select COUNT(*) as total_sale FROM retail_sales
-- how many unique customers we have?
SELECT COUNT(DISTINCT customer_id) FROM retail_sales
--what categories we have?
SELECT DISTINCT category FROM retail_sales


--Data Analysts & Business Key Problems & Answers


--0.1 Write a SQL query to retrieve all columns for sales made on 2022-11-05

SELECT * FROM retail_sales
WHERE sale_date='2022/11/05'

--Q.2 Write a SQL query to retrieve all transactions where the category is "Clothing' and the quantity sold is more than 10 in the month of Nov-2022

SELECT category,SUM(quantiy) AS t_quantity FROM retail_sales
WHERE category='Clothing' AND
	TO_CHAR(sale_date,'YYYY-MM')='2022-11' AND
	quantiy>10
	
GROUP BY 1

--0.3 Write a SQL query to calculate the total sales (total sale) for each category.
SELECT category,SUM(total_sale) as total_sale ,COUNT(*) as total_orders FROM retail_sales GROUP BY 1

--0.4 write a SQL query to find the average age of customers who purchased itens from the 'Beauty category.

SELECT AVG(age) as avg_age FROM retail_sales
where category='Beauty'




--Q.5 write a SQL query to find all transactions where the total sale is greater than 1000.
SELECT transactions_id,total_sale FROM retail_sales
WHERE total_sale>1000


--Q.6 write a SQL query to find the total number of transactions (transaction 16) made by each gender in each category.
SELECT gender,category,COUNT(transactions_id) FROM retail_sales GROUP BY 
gender,category
ORDER BY 1

--Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year

SELECT year,month,avg_sale FROM (
SELECT EXTRACT(YEAR FROM sale_date) AS year,
		EXTRACT(MONTH FROM sale_date) AS month,
ROUND(AVG(total_sale)) 

as avg_sale,
RANK() OVER(PARTITION BY EXTRACT (YEAR FROM sale_date) ORDER BY AVG(total_sale) DESC)
FROM retail_sales
GROUP BY 1,2
ORDER BY 1,3 DESC
) as t1 where rank =1

--Q.8 Write a SQL query to find the top 5 customers based on the highest total sales
SELECT customer_id,sum(total_sale) AS total_sale FROM retail_sales
GROUP BY 1
ORDER BY total_sale DESC
LIMIT 5


--0.9 write a SQL query to find the number of unique customers who purchased items from each category.
SELECT category,COUNT(DISTINCT customer_id) FROM retail_sales
GROUP BY 1

--write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening> 17)
SELECT 
	CASE 
		when EXTRACT(HOUR FROM sale_time)<12 then 'morning'
		when EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 then  'afternoon'
		else 'evening'
	end as shift,
	COUNT(quantiy)
	FROM retail_sales
	GROUP BY 1
