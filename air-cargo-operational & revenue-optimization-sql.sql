-- 1. Create a database named AirCargo and import ticket_details.csv,routes.csv, passengers_on_flights.csv, and customer.csv from the given
-- resources into it.

create database aircargo;
use aircargo;

-- 2.Create an ER diagram for the given airlines' database.

-- 3.Write a query to display all the passengers who have traveled on routes 01 to 25 from the passengers_on_flights table.
select * from passengers_on_flights
where route_id between 01 and 25;

-- 4.Write a query to identify the number of passengers and total revenue in business class from the ticket_details table.
select count(customer_id) as Passenger_Count, sum(Price_per_ticket) from ticket_details
where class_id='Bussiness';

-- 5.Write a query to display the full name of the customer by extracting the first name and last name from the customer table.
select concat(first_name,' ',last_name) as full_name from customer;

-- 6.Write a query to extract the customers who have registered and booked a ticket from the customer and ticket_details tables.
select c.customer_id,c.first_name,t.p_date,t.aircraft_id,t.class_id from customer c
inner join ticket_details t
on c.customer_id=t.customer_id;  

-- 7.Write a query to identify the customer’s first name and last name based on their customer ID and brand (Emirates) from the ticket_details table.
select first_name,last_name from customer
where customer_id in (select customer_id from ticket_details where brand='Emirates');  

-- 8.Write a query to identify the customers who have traveled by Economy Plus class using the sub-query on the passengers_on_flights table.
select distinct customer_id from passengers_on_flights
where customer_id in (select customer_id from passengers_on_flights where class_id='Economy plus');

-- 9.Write a query to determine whether the revenue has crossed 10000 using the IF clause on the ticket_details table.
select if (sum(Price_per_ticket)>10000, 'Revenue is > 10000','Revenue is < 10000') as Revenue_status from ticket_details;

-- 10.Write a query to create and grant access to a new user to perform database operations.
drop user if exists 'junior'@'localhost';
create user 'junior'@'localhost' identified by 'junior123';
grant execute on aircargo.*to'junior'@'localhost';

-- 11.Write a query to find the maximum ticket price for each class using window functions on the ticket_details table.
select distinct class_id, max(Price_per_ticket) over(partition by class_id) max_price from ticket_details;

-- 12.Write a query to extract the passengers whose route ID is 4 by improving the speed and performance of the passengers_on_flights table using the index.
select * from passengers_on_flights where route_id=4;
create index route_id on passengers_on_flights(route_id);
select * from passengers_on_flights where route_id=4;

-- 13.For route ID 4, write a query to view the execution plan of the alter passengers_on_flights table.
explain select * from passengers_on_flights where route_id=4;

-- 14.Write a query to calculate the total price of all tickets booked by a customer across different aircraft IDs using the rollup function.
select customer_id,aircraft_id, sum(no_of_tickets*Price_per_ticket)as Total_price from ticket_details
group by customer_id,aircraft_id with rollup;

-- 15.Write a query to create a view with only business class customers and the airline brand.
create view Bussiness_class as select customer_id,class_id,brand from ticket_details
where class_id='Bussiness';

-- 16.Write a query to create a stored procedure that extracts all the details from the routes table where the traveled distance is more than 2000 miles.

USE `aircargo`;
DROP procedure IF EXISTS `Get_Customers_Above_2KD`;

DELIMITER $$Price_per_ticket
USE `aircargo`$$
CREATE PROCEDURE Get_Customers_Above_2KD ()
BEGIN
select * from routes where distance_miles>2000;
END$$

DELIMITER ;

-- 17.Using GROUP BY, determine the total number of tickets purchased by each customer and the total price paid.
select customer_id,sum(no_of_tickets)as Total_no_of_tickets,sum(Price_per_ticket)as Total_price from ticket_details
group by customer_id;

-- 18.Calculate the average number of passengers per flight route.
select avg(customer_id)as Average_no_of_Passengers,route_id from passengers_on_flights
group by route_id;
















                                                                                                                                    
