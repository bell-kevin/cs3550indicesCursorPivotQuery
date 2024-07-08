<a name="readme-top"></a>

# Assignment 8 - Indices, Cursor and Pivot Query

     Northwind customers call the support team at the Northwind company to have their questions answered about their orders. When a customer support representative receives a call, the representative asks typically for the phone number of the customer and search for the customer information based on the phone number. The phone number information is available in Customers table. The support staff is complaining that the search based on the phone number is slow (assuming that Northwind has millions of customers). Propose and implement a solution to the situation.
     
    Question 2 is a Star Question. Refer to the video below for further explanation. If you look at the products table, we have a few discontinued products. For example, products with productid 5,9,17 (and few more) are discontinued. We want to remove traces or orders that contain such products.  In order to remove traces, we first remove all the order detail items that consist of such products.  Removing orders is a bit tricky. An order may contain multiple products within a single order. We should remove the order only if it only contains a product that is discontinued. For example,  order with order id 10279, only consists of one product in order details that is discontinued. So for such order, we will remove both orders and order details. But order with order id 10265 consists of two products as part of the order. One with product id 17 and one with product id 70. We will remove from the order details table the entry with product id 17. We will keep in Order Details table the entry with 70. And we will not remove the entry 10265 in Orders tables.  Use the following algorithm to achieve this. Refer to the help queries and solution template. The files are availabel here in Canvas: template file: $IMS-CC-FILEBASE$/cursor_assignment_solution_template.sql The help file is available here. The files are available here also.                                                                                                                                                                                                                                               (1) cursor_assignment_solution_template.sql (2) assignment_8_help.sql 

    Download assignment_8_help.sql                                                                                                                                                                                                                                                                                                                             Create a stored procedure that will remove entries with a particular product id from the order details table. Name it sp_remove_order_details_by_product_id.
        Create a cursor on the products table that will select discontinued products. 
        For each such product item, create a temp table that will hold order ids that consists of only one product with a discontinued product. 
        Use the stored procedure sp_remove_order_details_by_product_id to remove the order details item with discontinued products. 
        Use the temp table, to delete the entries from the orders table. 
        Note: If a single order consists of 2 discontinued products, the above algorithm may not work. Just ignore that case.
    Pivot Query. (40points)
        Write a pivot query to find out the average unit price for 3 categories of products:  Beverages, Condiments and Produce. The final outcome will look like this (note: your values may be different than the values below).
        Beverages  	Condiments 	Produce
        37.9791 	23.0625 	32.37
        n order to verify the pivot query in 3, write a query that will find the average unit price of the same 3 categories of products but will produce results like this:
        CategoryName 	Avg Unit Price
        Beverages 	37.9791
        Condiments 	23.0625
        Produce 	32.37

 
Submission:

    A8_first_last_q1.docx/pdf file that consists of the proposed strategy and its implementation. 
    (1) A8_first_last_sp_remove_order_details_by_product_id.sql consisting of the stored procedure. (2) A8_first_last_q2.sql consisting of the batch file containing the batch SQL to solve problem 2. 
    A8_first_last_q3.sql consisting of both the pivot query and the group by query. 

 

 
Assignment 8 - Indices, Cursor and Pivot Query		
Assignment 8 - Indices, Cursor and Pivot Query
Criteria	Ratings	Pts
1.1 Correct Strategy Proposed - ..........
	
15 to >0 pts
Full Marks
0 pts
No Marks
	
/ 15 pts
1.2 Index correctly implemented - .........
	
15 to >0 pts
Full Marks
0 pts
No Marks
	
/ 15 pts
3.1 Correct base select query is defined for the pivot
	
10 to >0 pts
Full Marks
0 pts
No Marks
	
/ 10 pts
3.2 Correct aggregate function is used for Pivot
	
10 to >0 pts
Full Marks
0 pts
No Marks
	
/ 10 pts
3.3 Correct pivot columns are used
	
5 to >0 pts
Full Marks
0 pts
No Marks
	
/ 5 pts
3.4 Final output is modified correctly
	
10 to >0 pts
Full Marks
0 pts
No Marks
	
/ 10 pts
3.5 Pivot query is verified by writing a normal select query with correct aggregate function and group by.
	
5 to >0 pts
Full Marks
0 pts
No Marks
	
/ 5 pts
2.1 sp_remove_order_details_by_product_id stored procedure written correclty.
	
10 pts
Full Marks
0 pts
No Marks
	
/ 10 pts
2.2 Declare cursor syntax is correct.
	
5 pts
Full Marks
0 pts
No Marks
	
/ 5 pts
2.3 Correct select query used for the cursor.
	
5 pts
Full Marks
0 pts
No Marks
	
/ 5 pts
2.4 Cursor loop is correct - Fetch, @@Fetch Status, while loop, open cursor, close cursor etc. utilized correctly.
	
20 to >0 pts
Full Marks
0 pts
No Marks
	
/ 20 pts
2.5 temp order removal table created correctly.
	
5 to >0 pts
Full Marks
0 pts
No Marks
	
/ 5 pts
2.6 temp table consists of orders that has only one order detail with discontinued product id.
	
10 to >0 pts
Full Marks
0 pts
No Marks
	
/ 10 pts
2.7 Correct use of the stored procedure to remove traces of discontinued order details from product id.
	
5 to >0 pts
Full Marks
0 pts
No Marks
	
/ 5 pts
2.8 using #temp table to remove traces from orders using delete statement.
	
5 to >0 pts
Full Marks
0 pts
No Marks
	
/ 5 pts
2.9 Cursor closed and deallocated.
	
5 to >0 pts
Full Marks
0 pts
No Marks
	
/ 5 pts
2.10 Traces of discontinued product ids are removed correctly from the order details table.
	
10 to >0 pts
Full Marks
0 pts
No Marks
	
/ 10 pts
2.11 Traces of discontinued product ids removed correctly from Orders tables.
	
10 to >0 pts
Full Marks
0 pts
No Marks
	
/ 10 pts
2.12 No compilation or run time error executing the batch.
	
5 to >0 pts
Full Marks
0 pts
No Marks
	
/ 5 pts
2.13 Correct use of local variables if necessary to finish the batch.
	
5 to >0 pts
Full Marks
0 pts
No Marks
	
/ 5 pts
Total Points: 0

Choose a submission type


--------------------------------------------------------------------------------------------------------------------------
== We're Using GitHub Under Protest ==

This project is currently hosted on GitHub.  This is not ideal; GitHub is a
proprietary, trade-secret system that is not Free and Open Souce Software
(FOSS).  We are deeply concerned about using a proprietary system like GitHub
to develop our FOSS project. I have a [website](https://bellKevin.me) where the
project contributors are actively discussing how we can move away from GitHub
in the long term.  We urge you to read about the [Give up GitHub](https://GiveUpGitHub.org) campaign 
from [the Software Freedom Conservancy](https://sfconservancy.org) to understand some of the reasons why GitHub is not 
a good place to host FOSS projects.

If you are a contributor who personally has already quit using GitHub, please
email me at **bellKevin@pm.me** for how to send us contributions without
using GitHub directly.

Any use of this project's code by GitHub Copilot, past or present, is done
without our permission.  We do not consent to GitHub's use of this project's
code in Copilot.

![Logo of the GiveUpGitHub campaign](https://sfconservancy.org/img/GiveUpGitHub.png)

<p align="right">(<a href="#readme-top">back to top</a>)</p>
