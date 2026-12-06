-- This file creates entries for the following simple tables:
-- plant_type, order_has-plant_form, plant, employee

USE backyardia;

SHOW TABLES FROM backyardia;


-- This phase populates employees, which are a subtype of people so we will create our first ten people and then make them into imployees.
INSERT INTO people (firstName, lastName)
VALUES ('Dad', 'Zora'),
	('Mom', 'Zora'),
    ('Rey', 'Zora'),
    ('Betul', 'Zora'),
    ('Neville', 'Longbottom'),
    ('Professor', 'Sprout'),
    ('Helga', 'Hufflepuff'),
    ('Gregor', 'Mendel'),
    ('Jeanne', 'Baret'),
    ('Carl', 'Linnaeus'),
    ('The', 'Theophratus');
    
SELECT * FROM people;

INSERT INTO employee (people_idpeople, isFamily, isCurrent)
VALUES (1, true, true),
	(2, true, true),
    (3, true, true),
    (4, true, true),
    (5, false, true),
    (6, false, true),
    (7, false, false),
    (8, false, false),
    (9, false, false),
    (10, false, false),
    (11, false, false);

SELECT * FROM employee;

-- Now we populate plant_type  THERE ARE ONLY SO MANY TYPES
INSERT INTO plant_type (id_type, plant_type)
VALUES(1,"flower"),
	(2,"herb"),
	(3,"berry"),
	(4,"root"),
	(5,"veggie");

SELECT* FROM plant_type;

-- Now we populate order_has-plant_form THERE ARE ONLY SO MANY TYPES
INSERT INTO order_has_plant_form (description)
VALUES ("seed"),
	("seedling"),
	("cutling"),
	("root");

SELECT * FROM order_has_plant_form;

-- Now we populate plant
INSERT INTO plant(plantname, description, plantorigin, plant_type_id_type)
VALUES ("marigold", "pretty flower", "friend", 1),
	("zinnia", "pretty flower", "friend", 1),
	("daisy", "pretty flower", "friend", 1),
	("fouroclockplant", "pretty flower", "friend", 1),
	("forgetmenot", "pretty flower", "friend", 1),
	("codeflower", "pretty flower", "friend", 1),
	("lily", "pretty flower", "friend", 1),
	("curly parsley", "for cooking", "natural grocers seeds", 2),
	("lavendar", "for sleep tea", "friend", 2),
	("rosemary", "for cooking", "fareway garden center", 2),
	("thyme", "for cooking", "heirloom catalog", 2),
	("basil", "for cooking", "heirloom catalog", 2),
	("oregano", "for cooking", "amazon seed", 2),
	("sage", "for cooking", "friend", 2),
	("garlic chives", "for cooking", "friend", 2),
	("chives", "for cooking", "friend", 2),
	("parsley", "for cooking", "heirloom catalog", 5),
	("scallion", "for cooking", "heirloom catalog", 5),
	("zuccini", "for cooking", "heirloom catalog", 5),
	("european eggplants", "for cooking", "heirloom catalog", 5),
	("european cucumbers", "for cooking", "heirloom catalog", 5),
	("Armenian cucumbers", "for cooking", "heirloom catalog", 5),
	("pickling cucumbers", "for cooking", "heirloom catalog", 5),
	("turkish peppers", "for cooking", "heirloom catalog", 5),
	("bell peppers", "for cooking", "heirloom catalog", 5),
	("cayene peppers", "for cooking", "heirloom catalog", 5),
	("shishito peppers", "for cooking", "heirloom catalog", 5),
	("beefstate tomatoes", "for cooking", "heirloom catalog", 5),
	("cherry tomatoes", "for cooking", "heirloom catalog", 5),
	("gooseberries", "nice to snack on", "heirloom catalog", 3),
	("raspberries", "nice to snack on", "heirloom catalog", 3),
	("blackberries", "nice to snack on", "heirloom catalog", 3),
	("ground cherries", "nice to snack on", "heirloom catalog", 3),
	("turnips", "nice to snack on", "heirloom catalog", 4),
	("Jerusalem artichoke", "nice to snack on", "heirloom catalog", 4),
	("cosmo", "pretty flower", "friend", 1);
    
select * from plant;

		

