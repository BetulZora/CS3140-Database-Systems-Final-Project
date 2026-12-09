-- One query must be a basic SELECT/FROM/WHERE query
-- See id and name of all plants
SELECT idplant, plantname FROM plant;


-- One query must answer a question that needs to join 2 or more tables
-- see all herbs
SELECT p.idplant as id, p.plantname as name, t.plant_type as type
FROM plant as p
inner join plant_type as t on p.plant_type_id_type = t.id_type
where t.plant_type = 'herb';


-- One query must have a subquery
-- See id and name of the most popular plant
SELECT p.idplant, p.plantname FROM plant as p 
WHERE p.idplant = (
	select popularplant.plant_idplant 
		from (select ohp.plant_idplant, count(*)  
			from order_has_plant as ohp
            group by ohp.plant_idplant 
            order by count(*) desc 
            limit 1) as popularplant);

-- see the most popular plant id and how many times it was ordered.
select plant_idplant, count(*)  from order_has_plant group by plant_idplant order by count(*) desc limit 1;


-- One query must have an aggregate function and GROUP BY clause
-- See how poplar the different types of plants are
SELECT t.plant_type as type, count(*) as popularity
FROM plant as p
inner join plant_type as t on p.plant_type_id_type = t.id_type
inner join order_has_plant as o on p.idplant = o.plant_idplant
group by t.plant_type;


-- One query must add a record to one or more tables.
-- Start a new order for customer 50, on Dec 25 2026 with no plants associated yet
insert into `order` (orderdate, customer_people_idpeople)
value('2025-12-25', 50);


-- You have foreign key ON DELETE constraints that make sense on a table/tables and write an SQL query to demonstrate how one of them works.
-- One query must delete a record from one or more tables.
-- we will delete an order from order and make sure customer 50 is still in customer but we must first get the id of that order
SET @newestorderid = (SELECT idorder from `order` where customer_people_idpeople =50 and orderdate = '2025-12-25');
SELECT * from `order` where idorder = @newestorderid;
delete from `order` where idorder = @newestorderid;
select * from customer where people_idpeople = 50;




