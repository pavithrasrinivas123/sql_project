

select Registration_No,Model,Area,city,state from car_detail join location WHERE car_detail.Location = location.Location_ID;



select Firstname,Lastname from customer join booking_details where customer.Customer_ID = booking_details.Customer_ID;


select Model,Make,Category,cost_per_day,no_of_persons from car_detail join car_category WHERE car_detail.Category = car_category.category_name;



select Firstname,Lastname,Make,Model,Category from customer 
join (booking_details join car_detail) 
where customer.Customer_ID = booking_details.Customer_ID and Registration_No = Car_Reg_No;



select category,count(Registration_No) from car_detail group by category;


select Address, count(Firstname) from customer group by Address;


select AVG(Total_Amount) from payment;


select Model_Year, count(Registration_No) from car_detail group by Model_Year;



select Firstname,Lastname from customer join booking_details where customer.Customer_ID = booking_details.Customer_ID and Return_Date = Actual_Return_Date
UNION
select Firstname,Lastname from customer join booking_details where customer.Customer_ID = booking_details.Customer_ID and Return_Date > Actual_Return_Date;


SELECT c.Firstname, c.Lastname
FROM customer c
INNER JOIN booking_details b
ON c.Customer_ID = b.Customer_ID
WHERE c.Gender = 'Male';



SELECT c.Firstname, c.Lastname
FROM customer c
JOIN booking_details b ON c.Customer_ID = b.Customer_ID
JOIN payment p ON b.Payment_ID = p.Payment_ID
WHERE p.Total_Amount > 1250
AND NOT EXISTS (
    SELECT 1
    FROM customer c2
    WHERE c2.Gender = 'Male' AND c2.Customer_ID = c.Customer_ID
);


SELECT cd.Make, cd.Model, cd.Model_Year
FROM car_detail cd
JOIN booking_details bd ON cd.Registration_No = bd.Car_Reg_No
WHERE cd.Model_Year > 2017
AND NOT EXISTS (
    SELECT 1
    FROM car_detail cd2
    WHERE cd2.Model_Year <= 2017 
    AND cd2.Registration_No = cd.Registration_No
);
