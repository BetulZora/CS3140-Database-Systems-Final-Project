"""
    This script runs a front-end that satisfies the requirements of the assignment.
    """
import mysql.connector as mysql
import random
from datetime import date, timedelta



def askforprofileandorder(db,oderingplant=None):
    #print("hello askforprofileandorder")
    y = input("Are you already a customer? [y/n] ").strip().lower()
    if y not in "yn":
        print("There was a problem :: Starting over")
        return
    
    cursor = db.cursor()
    customerid = "0" # This is a temporary value
    if y == "y":
        customerid = input("Please enter your id: \nEnter rr to look up your id by name").lower().strip()
        if customerid == "rr":
            firstName = input("Please enter your first name with the first letter capitalized: ")
            lastName = input("Please enter your last name with the first letter capitalized: ")
            phone = input("Please enter your phone number in xxxxxxxxxx format: ")
            query = f"SELECT people_idpeople from customer join people on people_idpeople = idpeople where firstName = %s and lastName = %s and phone_number = %s"
            cursor.execute(query, (firstName,lastName,phone))
            try:
                customerid = cursor.fetchone()[0]
            except:
                cursor.close()
                print("Something went wrong getting your id, please try again")
                return
    
    elif y == "n":
        print("LETS CREATE AN ACCOUNT")
        h = input("type Q to exit").strip().lower()
        if  h == "q":
            cursor.close()
            print("Quitting.....")
            return
        firstName = input("Please enter your first name with the first letter capitalized: ")
        lastName = input("Please enter your last name with the first letter capitalized: ")
        phone = input("Please enter your phone number in xxxxxxxxxx format: ")
        email = input("Please enter your email: ")
        wayfound = input("How did you find us? (ex Facebook, Instragram, word of mouth)")
        rightnow = date.today().isoformat()
        createperson = "INSERT INTO people (firstName, lastName) values(%s,%s)"
        cursor.execute(createperson, (firstName,lastName))
        createcustomer = f"INSERT INTO customer (people_idpeople, contact_employee, firstcontact, wayfound, email, phone_number, personalnote) values(LAST_INSERT_ID(), 3, %s, %s, %s, %s,%s)"
        cursor.execute(createcustomer, (rightnow, wayfound,email,phone,"Dad's best friend"))
        query = "SELECT LAST_INSERT_ID()"
        cursor.execute(query)
        customerid = cursor.fetchone()[0]
        print("The customer id is "+ str(customerid))
    
    
    # First look up if the customer has any orders that are active for the day  
    today = date.today().isoformat()
    customerorder = f"SELECT idorder from `order` where customer_people_idpeople = %s and orderdate = %s"
    cursor.execute(customerorder, (customerid, today))
    customerorderid = None
    all = cursor.fetchall()
    if len(all)<1:
        createanorder = f"INSERT INTO `order` (orderdate, customer_people_idpeople) value(%s,%s)"
        cursor.execute(createanorder, (today,customerid))
        query = "SELECT LAST_INSERT_ID()"
        cursor.execute(query)
        customerorderid = cursor.fetchone()[0]
        print("Your order id is "+ str(customerorderid))
    else:
        customerorderid = all[0][0]
        print("Your order id is "+ str(customerorderid))
    
    # So now we know the customer has a valid orderid
    if oderingplant: # This is None if the customer has not yet specified it, is not None if they have and we already have an order
        print("We will use the plant you saw previously.")
    else: #This is the block executed when the customer doesn't know what to order.
        oderingplant = input("Please enter the id of the plant you wish to order, or  type E and enter to browse").strip().lower()
        if oderingplant == 'e':
            cursor.close()
            return
    
    #get all orderform plants
    fromq = "Select idorder_has_plant_form, description from order_has_plant_form"
    cursor.execute(fromq)
    allforms = cursor.fetchall()
    for form in allforms:
        statement = "For "+ str(form[1]) + " enter " + str(form[0])
        print(statement)
    formselected = input("Choose one of the above and press enter: ").strip()
    
    orderaplant =f"INSERT INTO order_has_plant (order_idorder, plant_idplant, order_has_plant_form_idorder_has_plant_form) value (%s,%s,%s)"
    cursor.execute(orderaplant, (customerorderid, oderingplant, formselected))
    print("Your order has been placed. You will be returned to the main menu.")
    cursor.close()
    db.commit()
    
        
        
        
        
    
def displayAllPlants(db):
    cursor = db.cursor()
    query = "SELECT idplant, plantname FROM plant"
    cursor.execute(query)
    #print(query)
    records = cursor.fetchall()
    if(len(records)<1):
        print("There are currently no plants in the database")
        cursor.close()
        return
    for record in records:
        statement = f'{record[1]} with id {record[0]}'
        print(statement)
    
    c = input("Do you wish to order? [y/n]: ").lower().strip()
    if c == 'y':
        cursor.close()
        d = input("Enter the id of the plant you wish to order: ").strip()
        try:
            d = int(d)
        except:
            print("There was a problem with your order, please start over")
            cursor.close()
            return
        cursor.close()
        askforprofileandorder(db, oderingplant=d)
    elif c == 'n':
        cursor.close()
        return #goback to main manu
    
    else:
        cursor.close()
        print("There was a problem with your order, please start over")
    
        
def askfortypeanddisplay(db):
    #print("hello askfortypeanddisplay")
    cursor = db.cursor()
    query = "SELECT id_type, plant_type FROM plant_type)"
    cursor.execute(query)
    #print(query)
    alltypes = cursor.fetchall()
    print("----------------------------------------\nThese are all the types:")
    for type in alltypes:
        print("For "+ type[1] +" : enter "+ type[0])
    r = int(input("Please enter the type: ").trim())
    if (r< len(alltypes)):
        print("There was an error with your entry, you must start over")
        cursor.close()
        return
    query = "SELECT p.idplant as id, p.plantname as name, t.plant_type as type FROM plant as p inner join plant_type as t on p.plant_type_id_type = t.id_type where t.id_type = %d"
    cursor.execute(query, r)
    allplants = cursor.fetchall()
    for plant in allplants:
        print(plant[1] + " with id "+ plant[0])
    c = input("Do you wish to order? [y/n]: ").lower().strip()
    if c == 'y':
        cursor.close()
        d = input("Enter the id of the plant you wish to order: ").strip()
        try:
            d = int(d)
        except:
            print("There was a problem with your order, please start over")
            cursor.close()
            return
            cursor.close()
            askforprofileandorder(db, oderingplant=d)
    elif c == 'n':
        cursor.close()
        return #goback to main manu
    
    else:
        cursor.close()
        print("There was a problem with your order, please start over")
    

    
        
def printmostpopular(db):
    cursor = db.cursor()
    query = "SELECT p.idplant, p.plantname FROM plant as p WHERE p.idplant = (select popularplant.plant_idplant from (select ohp.plant_idplant, count(*) from order_has_plant as ohp group by ohp.plant_idplant order by count(*) desc limit 1) as popularplant)"
    cursor.execute(query)
    #print(query)
    records = cursor.fetchall()
    if(len(records)<1):
        print("No records returned")
        cursor.close()
        return
    for record in records:
        statement = f'The most popular plant is {record[1]} with id {record[0]}'
        print(statement)
        c = input("Do you wish to order? [y/n]: ").lower().strip()
        if c == 'y':
            cursor.close()
            askforprofileandorder(db, oderingplant=int(record[0]))
        elif c == 'n':
            cursor.close()
            return #goback to main manu
def asktypeandprintmostpopular(db):
    cursor = db.cursor()
    query = "SELECT id_type, plant_type FROM plant_type"
    cursor.execute(query)
    #print(query)
    alltypes = cursor.fetchall()
    print("----------------------------------------\nThese are all the types:")
    for type in alltypes:
        print("For "+ type[1] +" : enter "+ str(type[0]))
    r = int(input("Please enter the type: ").strip())
    if (r> len(alltypes)):
        print("There was an error with your entry, you must start over")
        cursor.close()
        return

    query = "SELECT p.idplant, p.plantname FROM plant as p WHERE p.idplant = (select popularplant.plant_idplant from (select ohp.plant_idplant, count(*)  from order_has_plant as ohp join plant as pl on ohp.plant_idplant = pl.idplant where pl.plant_type_id_type = "+ str(r)+" group by ohp.plant_idplant  order by count(*) desc limit 1) as popularplant);"
    cursor.execute(query)
    #print(query)
    records = cursor.fetchall()
    if(len(records)<1):
        print("No records returned")
        cursor.close()
        return
    for record in records:
        statement = f'The most popular plant is {record[1]} with id {record[0]}'
        print(statement)
        c = input("Do you wish to order? [y/n]: ").lower().strip()
        if c == 'y':
            cursor.close()
            askforprofileandorder(db, oderingplant=int(record[0]))
        elif c == 'n':
            cursor.close()
            return #goback to main manu



def acton(c,db):
    if c == "m":
        askforprofileandorder(db)
    elif c == "1":
        displayAllPlants(db)
    elif c == "2":
        askfortypeanddisplay(db)
    elif c == "3":
        printmostpopular(db)
    elif c == "4":
        asktypeandprintmostpopular(db)
    else:
        print("ERROR: There was a problem with your choice.")
        

def presentmenu():
    print("--------------------------------------------------------")
    print("Please choose one of the below:")
    print("If you wish to order, enter M")
    print("1 - I want to see the list of all plants")
    print("2 - I want to see all plants by type")
    print("3 - I want to see the most popular plant")
    print("4 - I want to see the most popular plant by type")
    print("Q - I am done")

def main():
    print("***************************************************")
    print("**         Welcome to Backyard Iowa              **")
    #Ask the customer for their password
    password = input("please enter your password for the root user: ")
    db = mysql.connect(
            host = "localhost",
            user = "root",
            passwd = password,
            database = "backyardia")
        
    while True:
        presentmenu()
        options = "m1234q"
        c = input("press enter to select: ").lower().strip()
        if (len(c)!=1):
            print("ERROR: There was a problem with your choice.")
            continue
        
        if c in options:
            if c== "q":
                break
            acton(c,db)
        else:
            print("ERROR: Please choose from the available options!")
            
    print("****************************************************************")
    print("Have a nice day!")

    
    

if __name__ == "__main__":
    main()
