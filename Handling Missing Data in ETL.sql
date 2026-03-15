create database handling;
use handling;

### SECTION B – PRACTICAL QUESTIONS

CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Name VARCHAR(50),
    City VARCHAR(50),
    Monthly_Sales INT,
    Income INT,
    Region VARCHAR(20));
    
    
    INSERT INTO Customers (Customer_ID, Name, City, Monthly_Sales, Income, Region)
VALUES 
(101, 'Rahul Mehta', 'Mumbai', 12000, 65000, 'West'),
(102, 'Anjali Rao', 'Bengaluru', NULL, NULL, 'South'), -- NaN ki jagah NULL 
(103, 'Suresh Iyer', 'Chennai', 15000, 72000, 'South'),
(104, 'Neha Singh', 'Delhi', NULL, NULL, 'North'),
(105, 'Amit Verma', 'Pune', 18000, 58000, NULL), -- Region Missing [cite: 25, 28]
(106, 'Karan Shah', 'Ahmedabad', NULL, 61000, 'West'),
(107, 'Pooja Das', 'Kolkata', 14000, NULL, 'East'),
(108, 'Riya Kapoor', 'Jaipur', 16000, 69000, 'North');


select * from customers;


## Q8. Listwise Deletion 
#Remove all rows where Region is missing.
#Tasks:
#Identify affected rows
#Show the dataset after deletion
#Mention how many records were lost

SELECT * FROM Customers WHERE Region IS NULL;

DELETE FROM Customers WHERE Region IS NULL;


## Q9. Imputation 
#Handle missing values in Monthly_Sales using:
#Forward Fill
#Tasks:
#Apply forward fill
#Show before vs after values
#Explain why forward fill is suitable here

SELECT 
Customer_ID,
Name, 
Monthly_Sales AS Before_Value
from customers;

select 
Monthly_Sales
FROM Customers
where Monthly_sales is null = 0  
ORDER BY Customer_ID;


## Q10. Flagging Missing Data
#Create a flag column for missing Income.
#Tasks:
#Create Income_Missing_Flag (0 = present, 1 = missing)
#Show updated dataset
#Count how many customers have missing income

SELECT 
    Customer_ID,
    Income,
    CASE 
        WHEN Income IS NULL THEN 1 
        ELSE 0 
    END AS Income_Missing_Flag
FROM Customers;

SELECT COUNT(*) AS Missing_Income_Count 
FROM Customers 
WHERE Income IS NULL;