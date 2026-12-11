# CS3140-Database-Systems-Final-Project
This project is part of the backend of a long standing project. Initial versions of it satisfies the requirements of a final project for database focused class.

## Initial set up:
To get the initial database, open and run setup.sql in your workbench and then run init_simpletables.sql.

When you do this, you will have a database called backyardia (Backyard Iowa), in your local instance of MySQL and have the nonrandom parts of the database in place. This part is more or less "real data" with only a few fictional characters inserted into "people" and "employee" to meet the 10 columns requirement. Everything else is correct and accurate to real life, although less care is put into the "description" column of plant.  

## Populating with random data:
What's left is the random parts of the data. Run the script on populate_random.py to generate reasonable data. These are intended to be random but will produce data that meet the requirements. 

## Phase two query requirements:
Please find in the file called phasetwo.sql the queries commented with the assignment requirement the query addresses and the question it answers about the database.

## Simple python frontend:
The file called front-end.py is the python based front end for interacting on the terminal. It presents a menu to the customer. 
When you choose to order at any stage, it will ask you if you are a customer. 
If you wish, it will guide you in creating a customer.

## Mock data
I uploaded a dump of my mock database.
