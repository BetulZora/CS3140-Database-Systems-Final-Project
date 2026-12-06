## Discovery Text
We grow plants in our backyard. Each plant has a name and we categorize them by if it is a flower, herb, berry, veggie, or root. Where available, we like to keep information about the source of the plant. 
There are three of us, Mom, Betul and Rey -- for the assignment, let's expand it to employees
We have customers who ask for plants. We want to remember the first and last name of our customers, how they found us (maybe through Facebook or Reference) and the first date we exchanged with them. We would like to make special notes about customers so we can build a personal relationship with them (keep them short no more than 200 characters). We want a contact person for each customer. We do not delete information of employees or customers. For customers we save the date of last exchange. For employees we have a field called isCurrent which is set to false/zero if the employee is not with us.
Our customers can order the plants. Each order will save information on which plant was exchanged, what form it was exchanged in (exchange form is like seed, seedling, root, cutling) and what was received in exchange for it. Also the date of the order. The customer may cancel an order and we will save information on that. There can only be one order a day for each custoemr. The exchange is not a price because that would require a sales tax.


the intention of the kind of data for plant_type is: flower, herb, berry, veggie or root.
the intention of the kind of data for order_form is: seed, cutling, root, seedling

## Initial Entity List
- employee
- customer
- plant
- plant_type
- plant_source
- order
- order_form


## placeholder for other ideas
