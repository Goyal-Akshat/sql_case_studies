-- Retrive the total number of orders placed

SELECT COUNT(*) AS total_orders
FROM orders;

-- 21350

-- Retrieve the total revenue generated from all orders

SELECT ROUND(SUM(order_details.quantity * pizzas.price),2) AS total_sales
FROM
    order_details
JOIN
    pizzas ON order_details.pizza_id = pizzas.pizza_id;

-- 817860.05

-- Identify the most common pizza size ordered and their order_count, percentage of taotal pizzas ordered revenue and revenue percentage

WITH total_orders AS (
    SELECT SUM(quantity) AS total FROM order_details
),
total_revenue AS (
		SELECT ROUND(SUM(order_details.quantity * pizzas.price),2) AS total_sales
	FROM
	    order_details
	JOIN
	    pizzas ON order_details.pizza_id = pizzas.pizza_id
),
size_orders AS (
    SELECT
        p.size,
        SUM(od.quantity) AS order_count,
        ROUND(SUM(od.quantity * p.price)) AS revenue
    FROM pizzas p
    JOIN order_details od
        ON p.pizza_id = od.pizza_id
    GROUP BY p.size
)
SELECT
    s.size,
    s.order_count,
    ROUND(s.order_count * 100.0 / t.total, 2) AS percentage_order,
    s.revenue,
    ROUND(s.revenue * 100.0 / r.total_sales, 2) AS percentage_revenue
FROM size_orders s
CROSS JOIN total_orders t
CROSS JOIN total_revenue r
ORDER BY s.order_count DESC;

-- size     order_count	    percentage_order	revenue	    percentage_revenue
-- L	    18956	        38.24	            375319	    45.89
-- M	    15635	        31.54	            249382	    30.49
-- S	    14403	        29.05	            178077	    21.77
-- XL	    552	            1.11	            14076	    1.72
-- XXL	    28	            0.06	            1007	    0.12


-- Analyze the weekday distribution of order placement

WITH total_orders AS (
    SELECT COUNT(DISTINCT order_id) AS total
    FROM orders
),
total_revenue AS (
		SELECT ROUND(SUM(order_details.quantity * pizzas.price),2) AS total_sales
	FROM
	    order_details
	JOIN
	    pizzas ON order_details.pizza_id = pizzas.pizza_id
),
weekday_orders AS (
    SELECT
        DAYNAME(order_date) AS weekday,
        COUNT(DISTINCT o.order_id) AS order_count,
        ROUND(SUM(od.quantity*p.price),2) AS revenue
    FROM orders o
    JOIN
	    order_details od ON od.order_id = o.order_id
	 JOIN
		 pizzas p ON od.pizza_id = p.pizza_id
    GROUP BY DAYNAME(order_date)
)
SELECT
    w.weekday,
    w.order_count,
    ROUND(w.order_count * 100.0 / t.total, 2) AS percentage_orders,
    w.revenue,
    ROUND(w.revenue * 100.0 / r.total_sales, 2) AS sales_percentage
    
FROM weekday_orders w
CROSS JOIN total_orders t
CROSS JOIN total_revenue r
ORDER BY order_count DESC;

-- weekday	    order_count	    percentage_orders	    revenue	        sales_percentage
-- Friday	    3538	        16.57	                136073.90	    16.64
-- Thursday	    3239	        15.17	                123528.50	    15.10
-- Saturday	    3158	        14.79	                123182.40	    15.06
-- Wednesday	3024	        14.16	                114408.40	    13.99
-- Tuesday	    2973	        13.93	                114133.80	    13.96
-- Monday	    2794	        13.09	                107329.55	    13.12
-- Sunday	    2624	        12.29	                99203.50	    12.13

-- Calculate the percentage contribution of each pizza type to total revenue
SELECT
    pizza_types.category,
    (
        SUM(order_details.quantity*pizzas.price) / (
            SELECT
                ROUND(SUM(order_details.quantity*pizzas.price), 2) AS total_sales
            FROM
                order_details
            JOIN
                pizzas ON order_details.pizza_id = pizzas.pizza_id
        )
    ) * 100 AS percentage_contribution
FROM
    pizza_types
    JOIN pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
    JOIN order_details ON pizzas.pizza_id = order_details.pizza_id
GROUP BY
    pizza_types.category
ORDER BY
    percentage_contribution DESC;


-- Classic	26.906000
-- Supreme	25.456300
-- Chicken	23.955100
-- Veggie	23.682600

-- Analyze the cummulative revenue generated over time

SELECT 
    order_date,
    SUM(revenue) OVER (ORDER BY order_date) AS cum_revenue
FROM (
    SELECT 
        orders.order_date,
        SUM(order_details.quantity * pizzas.price) AS revenue
    FROM order_details
    JOIN pizzas 
        ON order_details.pizza_id = pizzas.pizza_id
    JOIN orders 
        ON orders.order_id = order_details.order_id
    GROUP BY orders.order_date
) AS sales
ORDER BY order_date;


-- ...
-- 2015-01-01	2713.85
-- 2015-01-02	5445.75
-- 2015-01-03	8108.15
-- 2015-01-04	9863.60
-- 2015-01-05	11929.55
-- 2015-01-06	14358.50
-- 2015-01-07	16560.70
-- 2015-01-08	19399.05
-- 2015-01-09	21526.40
-- 2015-01-10	23990.35
-- 2015-01-11	25862.65
-- ...



-- List the top 5 most ordered pizza types along with their quantities

SELECT
    pizza_types.name AS pizza_type,
    SUM(order_details.quantity) AS total_quantity
FROM
    pizza_types
JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN
    order_details ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizza_types.name
ORDER BY total_quantity DESC
LIMIT 5;


-- The Classic Deluxe Pizza	    2453
-- The Barbecue Chicken Pizza	2432
-- The Hawaiian Pizza	        2422
-- The Pepperoni Pizza	        2418
-- The Thai Chicken Pizza	    2371

-- Determine the distribution of orders by hour of the day

SELECT
    HOUR(order_time) AS hour, COUNT(order_id) AS order_count
FROM
    orders
GROUP BY HOUR(order_time)
ORDER BY HOUR(order_time);

-- 9	1
-- 10	8
-- 11	1231
-- 12	2520
-- 13	2455
-- 14	1472
-- 15	1468
-- 16	1920
-- 17	2336
-- 18	2399
-- 19	2009
-- 20	1642
-- 21	1198
-- 22	663
-- 23	28

-- Determine the top 3 most ordered pizza types based on revenue generated

SELECT
    pizza_types.name,
    SUM(order_details.quantity * pizzas.price) AS revenue
FROM
    pizza_types
JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN
    order_details ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizza_types.name
ORDER BY revenue DESC
LIMIT 3;

-- The Thai Chicken Pizza	    43434.25
-- The Barbecue Chicken Pizza	42768.00
-- The California Chicken Pizza	41409.50
