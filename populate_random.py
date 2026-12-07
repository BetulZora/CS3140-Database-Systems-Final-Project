"""
    This script in a tailored way populates the cutomer, order  and plant order table sof backyardia. All data here are fake. You will need your own password and your own instance of backyardia with setup.sql and init_simpletables already installed.
    """
import mysql.connector as mysql
import random
from datetime import date, timedelta



    
class Populator():
    def __init__(self,password):
        self.db = mysql.connect(
            host = "localhost",
            user = "root",
            passwd = password,
            database = "backyardia")
        self.cursor = self.db.cursor()
        
        
    def endcursor(self):
        self.cursor.close()
           
        
    def fillcustomer(self):
        #I want to avoid duplicate names for now.
        firstname = getrandomfirstname()
        lastname = getrandomlastname()
        while True:
            self.cursor.execute("select * from people where firstName = %s and lastName = %s", (firstname,lastname))
            resultset = self.cursor.fetchall()
            if not resultset:
                break
            
            firstname = getrandomfirstname()
            lastname = getrandomlastname()
        
        peoplequery = "INSERT INTO people (firstName,lastName) values (%s,%s)"
        self.cursor.execute(peoplequery,(firstname,lastname))
        
        self.cursor.execute("select idpeople from people where firstName = %s and lastName = %s", (firstname,lastname))
        resultset = self.cursor.fetchone()
        #print(resultset)
        
        id = resultset[0]
        email = firstname+lastname+"@giggles.com"    
        phone = random.randint(3190000000,3200000000)
        firstcontact = getrandomcontactdate()
        wayfound = random.choice(["facebook", "word of mouth", "google", "instagram"])
        personalnote = random.choice(["great person", "was just starting with a garden", "looking for specific lillies for professional garden", "brought their daughter"])
        
        peoplequery = "INSERT INTO customer (people_idpeople, phone_number, email, firstcontact, wayfound, personalnote) values (%s,%s,%s,%s,%s,%s)"
        self.cursor.execute(peoplequery,(id,phone, email, firstcontact,wayfound,personalnote))
        self.db.commit()
        
    def fillorder(self):
        #choose a random customer
        self.cursor.execute("SELECT people_idpeople, firstcontact, lastorderdate from customer")
        chosencustomer = random.choice(self.cursor.fetchall())
        #print(chosencustomer)   
        contactdate = str(chosencustomer[1])
        
        orderdate = getrandomcontactdate()
        while(contactdate> orderdate):
            orderdate = getrandomcontactdate()
        fullfilled = orderdate
        exchange = random.choice(["seeds", "berry shoots", "shallots", "ginger", "sorrell bundle", "dozen corn ears", "new organic fertilizer", "new minerals", "baked goods", "fruit tree seedling", "new pestcontrol oil"])
        self.cursor.execute("INSERT INTO `order` (orderdate, fullfilleddate,exchange, customer_people_idpeople) "
                            "VALUES (%s,%s,%s,%s)",(orderdate, fullfilled,exchange,chosencustomer[0]))
        
        if not chosencustomer[2]:
            self.cursor.execute("UPDATE customer SET lastorderdate = %s WHERE people_idpeople = %s ",(fullfilled, chosencustomer[0]))
        else:
            if str(chosencustomer[2])<orderdate:
                self.cursor.execute("UPDATE customer SET lastorderdate = %s WHERE people_idpeople = %s ",(fullfilled, chosencustomer[0]))
        self.db.commit()
    
        
        
    def fillorder_has_plant(self):
        
        self.cursor.execute("SELECT idplant from plant")
        allplants = self.cursor.fetchall()
        
        self.cursor.execute("SELECT idorder from `order`")
        allorders = self.cursor.fetchall()
        #we will code 3 plants for each order.
        
        for order in allorders:
            currentlist =[]
            
            for i in range(3):
                plantform = random.choice([1,2,3,4])
                pickone = random.choice(allplants)
                while pickone[0] in currentlist:
                    pickone = random.choice(allplants)
                #comes out of the loop with a plant not already on the list.
                
                self.cursor.execute("INSERT INTO order_has_plant (order_idorder, plant_idplant, order_has_plant_form_idorder_has_plant_form)"
                                    "VALUES(%s,%s,%s)", (order[0], pickone[0], plantform))
        
        self.db.commit()    

   
    def setcustomercontact_employee(self):
       self.cursor.execute("SELECT people_idpeople from employee where isCurrent = TRUE")
       allemps = self.cursor.fetchall()
       
       self.cursor.execute("SELECT people_idpeople from customer")
       allcustomers = self.cursor.fetchall()
       
       for customer in allcustomers:
           responsible_contact = random.choice(allemps)[0]
           self.cursor.execute("UPDATE customer "
                               "SET contact_employee = %s "
                               "WHERE people_idpeople = %s", (responsible_contact,customer[0]))
           
       self.db.commit()





def main():
    #Ask the customer for their password
    password = input("please enter your password: ")
    populator = Populator(password)
    for i in range(100):
        populator.fillcustomer()
    for i in range(100):
        populator.fillorder()
    populator.fillorder_has_plant()
    populator.setcustomercontact_employee()
    populator.endcursor()
    
def getrandomfirstname():
    value = random.randint(0,99)
    # this following array was generated by gemini
    first_names = [
        
    "Liam",
    "Olivia",
    "Noah",
    "Emma",
    "Oliver",
    "Charlotte",
    "Elijah",
    "Amelia",
    "James",
    "Sophia",
    "William",
    "Mia",
    "Benjamin",
    "Isabella",
    "Lucas",
    "Evelyn",
    "Henry",
    "Harper",
    "Theodore",
    "Camila",
    "Jack",
    "Gianna",
    "Levi",
    "Abigail",
    "Alexander",
    "Luna",
    "Mason",
    "Ella",
    "Michael",
    "Elizabeth",
    "Ethan",
    "Sofia",
    "Daniel",
    "Emily",
    "Jacob",
    "Avery",
    "Logan",
    "Mila",
    "Jackson",
    "Scarlett",
    "Sebastian",
    "Eleanor",
    "Aiden",
    "Madison",
    "Owen",
    "Chloe",
    "Samuel",
    "Ellie",
    "Ryan",
    "Nora",
    "Luke",
    "Hazel",
    "Nathan",
    "Zoey",
    "Isaac",
    "Riley",
    "Caleb",
    "Grace",
    "Dylan",
    "Violet",
    "Julian",
    "Aurora",
    "Wyatt",
    "Savannah",
    "Grayson",
    "Audrey",
    "Leviathan",
    "Bella",
    "Gabriel",
    "Claire",
    "Carter",
    "Skylar",
    "Jayden",
    "Lucy",
    "John",
    "Paisley",
    "Anthony",
    "Everly",
    "Lincoln",
    "Anna",
    "Christopher",
    "Caroline",
    "Andrew",
    "Nova",
    "Joshua",
    "Genesis",
    "Thomas",
    "Emilia",
    "Charles",
    "Kennedy",
    "Caleb",
    "Maya",
    "Eli",
    "Willow",
    "Aaron",
    "Kinsley",
    "Adrian",
    "Naomi",
    "Landon",
    "Elena",
]
    return first_names[value]
    
def getrandomlastname():
    value = random.randint(0,99)
    # this following array was generated by gemini
    last_names = [
    "Smith",
    "Johnson",
    "Williams",
    "Brown",
    "Jones",
    "Garcia",
    "Miller",
    "Davis",
    "Rodriguez",
    "Martinez",
    "Hernandez",
    "Lopez",
    "Gonzalez",
    "Wilson",
    "Anderson",
    "Thomas",
    "Taylor",
    "Moore",
    "Jackson",
    "Martin",
    "Lee",
    "Perez",
    "Thompson",
    "White",
    "Harris",
    "Sanchez",
    "Clark",
    "Ramirez",
    "Lewis",
    "Robinson",
    "Walker",
    "Young",
    "Allen",
    "King",
    "Wright",
    "Scott",
    "Torres",
    "Nguyen",
    "Hill",
    "Flores",
    "Green",
    "Adams",
    "Nelson",
    "Baker",
    "Hall",
    "Rivera",
    "Campbell",
    "Mitchell",
    "Carter",
    "Roberts",
    "Gomez",
    "Phillips",
    "Evans",
    "Turner",
    "Diaz",
    "Parker",
    "Cruz",
    "Edwards",
    "Collins",
    "Reyes",
    "Stewart",
    "Morris",
    "Morales",
    "Murphy",
    "Cook",
    "Rogers",
    "Gutierrez",
    "Ortiz",
    "Morgan",
    "Cooper",
    "Peterson",
    "Bailey",
    "Reed",
    "Kelly",
    "Howard",
    "Ramos",
    "Kim",
    "Cox",
    "Ward",
    "Richardson",
    "Watson",
    "Brooks",
    "Chavez",
    "Wood",
    "James",
    "Bennett",
    "Gray",
    "Mendoza",
    "Ruiz",
    "Hughes",
    "Price",
    "Alvarez",
    "Castillo",
    "Sanders",
    "Patel",
    "Myers",
    "Long",
    "Ross",
    "Foster",
    "Jimenez",
]     
    return last_names[value]
    
     
def getrandomcontactdate():   
    year = random.randint(2018, 2025)
    month = random.randint(1,12)
    day = random.randint(1,28) # I'll just forget about the extra days some months have.
    return f"{year:04d}-{month:02d}-{day:02d}"

def getrandomrecentdate():   
    year = 2026
    month = random.randint(3,11)
    day = random.randint(1,28) # I'll just forget about the extra days some months have.
    return f"{year:04d}-{month:02d}-{day:02d}"
    
if __name__ == "__main__":
    main()
