from database import view_table

data = view_table('Booking_Details')
print(data)

select avg(salary) from employee
group by department
having salary>avg(salary);

select name, salary from employee
where salary > (select avg(salary) from employee);


