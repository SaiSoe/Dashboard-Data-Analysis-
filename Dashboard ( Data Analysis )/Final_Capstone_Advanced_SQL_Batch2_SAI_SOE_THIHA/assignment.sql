-- FOR POWER BI

-- Sales Fact Table 
-- (Order ID, Customer ID , Employee ID , Order Date , Shipper ID , Ship Country , Product ID , Unit Price , Quantity)
-- Line Total ( Unit Price * Quantity , rounded to 2 decimals)
-- Round((unit_price * quantity)::numeric,2)
SELECT
	od.order_id,
	o.customer_id ,
	o.employee_id ,
	o.order_date ,
	o.ship_via ,
	o.ship_country ,
	od.product_id,
	od.unit_price,
	od.quantity,
	ROUND((od.unit_price * od.quantity)::NUMERIC, 2) AS line_total
FROM
	order_details od
LEFT JOIN orders o 
ON
	o.order_id = od.order_id
ORDER BY
	product_id
--LIMIT 5
;


-- Product Dimension
-- (Product ID , Product Name , Category ID , Category Name , Category Description , Supplier ID , Supplier Company Name , Supplier Country)
SELECT
	p.product_id ,
	p.product_name ,
	p.category_id ,
	c.category_name ,
	c.description ,
	s.supplier_id ,
	s.company_name ,
	s.country
FROM
	products p
LEFT JOIN categories c 
ON
	c.category_id = p.category_id
LEFT JOIN suppliers s 
ON
	s.supplier_id = p.supplier_id
--LIMIT 5
;


-- Customer Dimension
-- (Customer ID , Company Name , Country)
SELECT
	c.customer_id,
	c.company_name ,
	c.country
FROM
	customers c
--LIMIT 5
;


-- Shipper Dimension
-- (Shipper ID , Shipper Company Name)
SELECT
	s.shipper_id ,
	s.company_name
FROM
	shippers s;





-- For LOOKER


-- Top 10 Product by Sales
SELECT
    p.product_name,
    SUM(od.unit_price * od.quantity) AS "Total Sales Volume"
FROM
    order_details od
LEFT JOIN products p
    ON p.product_id = od.product_id
GROUP BY
    p.product_name
ORDER BY
    "Total Sales Volume" DESC
LIMIT 10;

-- Sales by Categories
SELECT
    c.category_name ,
    SUM(od.unit_price * od.quantity) AS "Total Sales Volume"
FROM
    order_details od
LEFT JOIN products p
    ON p.product_id = od.product_id
LEFT JOIN categories c
	ON c.category_id = p.category_id 
GROUP BY
    c.category_name 
ORDER BY
    "Total Sales Volume" DESC
;

-- Sales by Shipper
SELECT
    s.company_name ,
    SUM(od.unit_price * od.quantity) AS "Total Sales Volume"
FROM
    order_details od
LEFT JOIN orders o
    ON o.order_id = od.order_id 
LEFT JOIN shippers s 
	ON s.shipper_id = o.ship_via 
GROUP BY
    s.company_name  
ORDER BY
    "Total Sales Volume" DESC
;


-- Top 10 Customers by Sales
SELECT
    c2.company_name  ,
    SUM(od.unit_price * od.quantity) AS "Total Sales Volume"
FROM
    order_details od
LEFT JOIN orders o
    ON o.order_id = od.order_id
LEFT JOIN customers c2  
	ON c2.customer_id  = o.customer_id 
GROUP BY
    c2.company_name  
ORDER BY
    "Total Sales Volume" DESC
LIMIT 10;

-- Top 10 Countries by Sales
SELECT
    c2.country   ,
    SUM(od.unit_price * od.quantity) AS "Total Sales Volume"
FROM
    order_details od
LEFT JOIN orders o
    ON o.order_id = od.order_id
LEFT JOIN customers c2  
	ON c2.customer_id  = o.customer_id 
GROUP BY
    c2.country
ORDER BY
    "Total Sales Volume" DESC
LIMIT 10;

