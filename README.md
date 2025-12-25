\# Baked-In Profits: Pizza Performance Hub (SQL Project)



This project demonstrates \*\*SQL-based data analysis\*\* using a relational pizza sales database.

The goal is to analyse sales performance, customer ordering behaviour, and revenue trends

using structured SQL queries.



The project is documented through SQL scripts and a presentation PDF.



---



\## Project Objective

\- Analyse pizza sales using SQL

\- Identify top-selling pizzas and categories

\- Understand customer ordering patterns (size, time, revenue)

\- Demonstrate practical SQL skills for data analytics roles



---



\## Database Structure

The analysis is based on \*\*four relational tables\*\*:



1\. \*\*orders\*\*

&nbsp;  - order\_id

&nbsp;  - order\_date

&nbsp;  - order\_time



2\. \*\*order\_details\*\*

&nbsp;  - order\_details\_id

&nbsp;  - order\_id

&nbsp;  - pizza\_id

&nbsp;  - quantity



3\. \*\*pizzas\*\*

&nbsp;  - pizza\_id

&nbsp;  - pizza\_type\_id

&nbsp;  - size

&nbsp;  - price



4\. \*\*pizza\_types\*\*

&nbsp;  - pizza\_type\_id

&nbsp;  - name

&nbsp;  - category

&nbsp;  - ingredients



\### Table Relationships

\- `orders.order\_id` → `order\_details.order\_id`

\- `order\_details.pizza\_id` → `pizzas.pizza\_id`

\- `pizzas.pizza\_type\_id` → `pizza\_types.pizza\_type\_id`



---



\## Tools Used

\- SQL

\- MySQL / MySQL Workbench



---



\## Repository Contents



---



\## Analysis Covered



\### Basic SQL Analysis

\- Unique pizza categories

\- Pizza names and ingredients

\- Total number of orders

\- Total revenue generated

\- Highest priced pizza

\- Most common pizza size ordered



\### Intermediate SQL Analysis

\- Most ordered pizzas by quantity

\- Category-wise quantity distribution

\- Orders distribution by hour of the day

\- Top pizzas based on revenue



\### Advanced SQL Analysis

\- Percentage contribution of each category to total revenue

\- Cumulative revenue generated over time

\- Top pizza types by revenue within each category (using window functions)



---



\## How to Run the Project



1\. Create and select the database:

```sql

CREATE DATABASE pizzahut;

USE pizzahut;



