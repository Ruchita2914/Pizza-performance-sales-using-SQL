use pizzahut;
select * from pizzahut;
show tables;
select * from order_details;
select * from orders;
select * from pizza_types;
select * from pizzas;

select category,count(*) as category_count from pizza_types  group by category;

-- count how many unique types of pizzas are theree
SELECT category, COUNT(*) AS category_count
FROM pizza_types
GROUP BY category;

-- various names of pizzas
select distinct name from pizza_types group by name;

-- unique ingrediants used in pizzas
select distinct ingredients from pizza_types group by ingredients;



select * from pizzas;

-- was trying joining 3 tables
select pt.name,pt.category ,p.price from pizza_types as pt 
join pizzas as p on pt.pizza_type_id = p.pizza_type_id group by pt.name,p.price,pt.category order by pt.category ;

-- 
select od.order_id ,od.quantity,p.price,pt.category,pt.name from order_details as od 
right join pizzas as p on p.pizza_id=od.pizza_id 
join pizza_types as pt on p.pizza_type_id = pt.pizza_type_id order by p.price desc limit 5 ;

-- total numbers of orders palaced
select count(order_id) as Total_no_orders from orders;

-- Calculate the total revenue(quantity * price) generated from pizza sales.
select round(sum(od.quantity * p.price),2)as 
total_sales from order_details as od
 join pizzas as p on od.pizza_id=p.pizza_id;


-- Identify the highest-priced pizza.
select pt.name as pizza_name,p.price as highest_prize from pizza_types 
as pt join pizzas as p on pt.pizza_type_id=p.pizza_type_id
order by price desc limit 1 ;


#Intermediate Level

-- Identify the most common pizza size ordered.
select * from orders;

SELECT p.size, COUNT(*) AS order_count
FROM pizzas AS p
JOIN order_details AS od ON p.pizza_id = od.pizza_id
GROUP BY p.size
ORDER BY order_count DESC
LIMIT 4;

-- List the top 5 most ordered pizza types along with their quantities.
select pt.name,sum(od.quantity)as quantity from
pizza_types as pt join pizzas as p on pt.pizza_type_id
 =p.pizza_type_id join order_details as od on od.
 pizza_id = p.pizza_id group by pt.name 
 order by quantity desc limit 5;

-- Join the necessary tables to find the total quantity of each pizza category ordered.
select * from pizza_types;
select sum(od.quantity) as total_quantity,pt.category 
as pizza_category from order_details as od 
join pizzas as p on od.pizza_id=p.pizza_id 
join pizza_types as pt on pt.pizza_type_id =
pt.pizza_type_id group by pt.category ;

-- Join relevant tables to find the category-wise distribution of pizzas.
select * from order_details;
select pt.category as Categories,max(od.order_id) 
as Distribution_pizzas from pizza_types as pt
 join pizzas as p on pt.pizza_type_id = p.pizza_type_id
join order_details as od on od.pizza_id = p.pizza_id 
group by pt.category;

-- Group the orders by date and calculate
-- the average number of pizzas ordered per day.
select round(avg(quantity),0)from
(select o.order_date ,sum(od.quantity) as quantity from orders as o
 join order_details as od on o.order_id=od.order_id 
group by o.order_date)as order_quantity;

-- Determine the top 3 most ordered pizza types based on revenue.
select pt.name as famous ,sum(p.price*od.quantity) as
Revenue from pizza_types as pt 
join pizzas as p on pt.pizza_type_id = p.pizza_type_id
join order_details as od on od.pizza_id=p.pizza_id  
group by pt.name 
order by name desc limit 3 ;

-- Determine the distribution of orders by hour of the day.
select count(od.order_id) as orders,hour(o.order_time) as 
hours from order_details as od 
join orders as o on od.order_id=o.order_id 
 group by od.order_id order by od.order_id  ;


#Advanced Level

-- Calculate the percentage contribution of each  pizza type to total revenue.
 
 SELECT 
    ROUND(SUM(order_details.quantity * pizzas.price) / (SELECT 
                    SUM(order_details.quantity * pizzas.price)
                FROM
                    order_details
                        JOIN
                    pizzas ON order_details.pizza_id = pizzas.pizza_id) * 100,
            2) AS revenue,
    pizza_types.category
FROM
    order_details
        JOIN
    pizzas ON order_details.pizza_id = pizzas.pizza_id
        JOIN
    pizza_types ON pizzas.pizza_type_id = pizza_types.pizza_type_id
GROUP BY pizza_types.category
ORDER BY revenue DESC;
 
 
 
 -- Analyze the cumulative revenue generated over time.

select order_date,sum(revenue)over (order by order_date)as cumulative_revenue from 
(select orders.order_date,
sum(order_details.quantity* pizzas.price)as revenue 
from order_details join pizzas on order_details.pizza_id=pizzas.pizza_id 
join orders on order_details.order_id=orders.order_id
group by orders.order_date
order by orders.order_date asc)as daily_revenue;
 
 
 -- Determine the top 3 most ordered pizza types based on revenue for each pizza category.
 
 select name,revenue from 
 (select name,category,revenue,
 rank()over(partition by category order by revenue desc)as rd from
 (select pt.name,pt.category,sum(od.quantity*p.price)as revenue from order_details as od 
 join pizzas as p on od.pizza_id=p.pizza_id
 join pizza_types as pt on pt.pizza_type_id=p.pizza_type_id
 group by pt.name,pt.category
 order by revenue desc)as a)as b where rd<=3 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 

 


 
 
 









