-- This query helps custmers get their id by entering in their firtname, lastname and phone number, the combination is expected to be unique 
SELECT people_idpeople 
from customer 
join people on people_idpeople = idpeople 
where firstName = 'Bob' 
and lastName = 'Builder' 
and phone_number = '3193199999';

-- creates the people id for a new customer
INSERT INTO people (firstName, lastName) 
values('Fun','Person');
-- creates the customer using the last id created 
INSERT INTO customer 
(people_idpeople, contact_employee, firstcontact, wayfound, email, phone_number, personalnote) 
values(LAST_INSERT_ID(), 3, '2026-12-11', 'Facebook', 'stuff@stuff.com', '3193199999','A friend from work');
-- Selects the customer's new ID for the other queries, saved in a variable in the frontend
SELECT LAST_INSERT_ID();

-- Looks up if the customer has an order for the day. Orders are grouped by day
SELECT idorder from `order` 
where customer_people_idpeople = 122 
and orderdate ='2026-12-11';

-- Create an order for the customer if none exists
INSERT INTO `order` (orderdate, customer_people_idpeople) 
value('2026-12-11',122);
-- Selects the new order's id for the other queries, saved in a variable in the frontend
SELECT LAST_INSERT_ID();

-- gets information from order_has_plant_form to display as menu in the frontend
Select idorder_has_plant_form, description 
from order_has_plant_form;

-- combines the previous information to add the plant into the form 
INSERT INTO order_has_plant 
(order_idorder, plant_idplant, order_has_plant_form_idorder_has_plant_form) 
value (80,10,1);

-- display all plants
SELECT idplant, plantname FROM plant;

-- display all plant types for a menu option
SELECT id_type, plant_type FROM plant_type;

-- displays all plants with the selected type
SELECT p.idplant as id, p.plantname as name, t.plant_type as type 
FROM plant as p 
inner join plant_type as t on p.plant_type_id_type = t.id_type 
where t.id_type = 2;

-- displays the most ordered plant in the collection
SELECT p.idplant, p.plantname 
FROM plant as p 
WHERE p.idplant = 
(select popularplant.plant_idplant 
from (
select ohp.plant_idplant, count(*) 
from order_has_plant as ohp 
group by ohp.plant_idplant 
order by count(*) 
desc limit 1) 
as popularplant);

-- displays most ordered plant for a specific type (change the type in line 73 between 1 and 5 
SELECT p.idplant, p.plantname 
FROM plant as p 
WHERE p.idplant = 
(select popularplant.plant_idplant 
from 
(select ohp.plant_idplant, count(*)  
from order_has_plant as ohp 
join plant as pl on ohp.plant_idplant = pl.idplant 
where pl.plant_type_id_type = 2 
group by ohp.plant_idplant  
order by count(*) 
desc limit 1) 
as popularplant);


-- You have foreign key ON DELETE constraints that make sense on a table/tables and write an SQL query to demonstrate how one of them works.
-- we will delete an order from order and make sure customer 50 is still in customer but we must first get the id of that order
insert into `order` (customer_people_idpeople, orderdate)
value(50, '2025-12-25');
SET @newestorderid = (SELECT idorder from `order` where customer_people_idpeople =50 and orderdate = '2025-12-25');
SELECT * from `order` where idorder = @newestorderid;
-- put an entry into the many-one relationship
INSERT INTO order_has_plant 
(order_idorder, plant_idplant, order_has_plant_form_idorder_has_plant_form) 
value (@newestorderid,10,1);
select * from order_has_plant where order_idorder = @newestorderid;
delete from `order` where idorder = @newestorderid;
-- The customer still exits
select * from customer where people_idpeople = 50;
-- there are no plants for that order in the many to many relationship
select * from order_has_plant where order_idorder = @newestorderid;


