CREATE TABLE employers (
    Employee_ID INT PRIMARY KEY,
    Name VARCHAR(255),
    Age INT,
    Gender VARCHAR(50),
    Department VARCHAR(100),
    Job_Title VARCHAR(100),
    Experience_Years INT,
    Education_Level VARCHAR(100),
    Location VARCHAR(100),
    Salary INT
);
-- 1. Write a query to display all records from the employee table.
select * from employers;
select * from employers  order by Employee_ID desc;
-- 2. Write a query to display only emp_name and salary of all employees.
select name from employers;
-- 3. Write a query to display employees who belong to the 'IT' department.
select * from employers where department='Engineering' and job_title='Engineer' and education_level like 'M%';
select * from employers where department='Engineering';
-- 4. Write a query to display employees whose salary is greater than 30,000.
select name from employers where salary > 30000;
-- 5. Write a query to display employees hired after 2022-01-01.
select * from employers where experience_years>7;
select name , experience_years from employers order by experience_years desc;
-- 6. Write a query to insert one new employee into the employee table.
insert into employers
(Employee_ID,Name,Age,Gender,department,job_title,experience_years,education_level,location,salary)
values(10001,'Mkiran',1000,'Female','Sales','poorman',700,'Bachelor','Hyderabad',60000);
-- 7. Write a query to insert multiple employees in a single query.
insert into employers(Employee_ID,Name,Age,Gender,department,job_title,experience_years,education_level,location,salary)
values(10002,'player',1000,'Female','Sales','poorman',700,'Bachelor','Hyderabad',60000),
(10003,'atagadu',1000,'Female','Sales','flashman',700,'Bachelor','Hyderabad',60000),
(10004,'bedha atagadu',1000,'Female','Sales','poorman',700,'Bachelor','Hyderabad',60000);
-- 8. Insert a new employee where salary is not provided (assume it can be NULL).
insert into employers(Employee_ID,Name,Age,Gender,department,job_title,experience_years,education_level,location)
values(10005,'Mkiran',1000,'Female','Sales','poorman',700,'Bachelor','Hyderabad');
select * from employers  order by Employee_ID desc;
insert into employers values(10006,'Mkiran',1000,'Female','Sales','poorman',700,'Bachelor','Hyderabad'); 
-- we can use values direct
-- 9.Write a query to update the salary of an employee whose emp_id = 101.
update employers set salary= 199999 where employee_id =101;
select * from employers where employee_id=101;

-- 10. Write a query to increase salary by 10% for employees in the HR department.
update employers set salary = salary+(salary*10/100) where department ='HR';
select * from employers where department='HR';
-- 11. Write a query to change the department of an employee named 'Ravi' to 'Finance'.
update employers set department = 'Finance' where name='Ravi';
select * from employers where name='Rosemary Barger';

select name from employers where name like'R%';
select name from employers where name = 'Rosemary Barger';

-- 12. Write a query to delete an employee whose emp_id = 120.
delete from employers where employee_id=120;
select * from employers where employee_id=120;
-- 13. Write a query to delete all employees whose salary is less than 20,000
delete from employers where salary <20000;
select * from employers where salary <20000;
-- 14.Write a query to:
-- • Increase salary by 5,000
-- • Only for employees hired before 2021
-- • And belonging to the IT department
update employers set salary =salary+(5000) where experience_years >20 and department = 'Engineering';
select * from employers where experience_years >20 and department='Engineering';
-- 15. Write a query to:
-- • Insert a new employee
-- • Then update their salary
-- • Finally delete the employee if the salary is less than 25,000

insert into employers values(10009,'M kiran',1000,'trnas','Sales','prostitute',700,'BSC in prostitution','KBHP colony',100); 
select * from employers  order by Employee_ID desc;
-- 1. Write a query to display all employees working in the IT department.
select * from employers where department = 'IT';
-- 2. Write a query to display employees whose salary is greater than 25,000.
select * from employers where salary>=25000;
-- 3. Write a query to display employees whose city is 'Hyderabad'.
select * from employers where location = 'Hyderabad';
-- 4. Write a query to display employees whose emp_id is equal to 105.
select * from employers where employee_id=105;
-- 5. Write a query to display employees who work in HR and have a salary greater than 30,000.
select * from employers where department='HR' and salary>30000;
-- 6. Write a query to display employees who work in IT or Finance department.
select * from employers where department ='IT' or department='Finance';
-- 7. Write a query to display employees whose salary is less than 20,000 OR city is 'Chennai'.
select * from employers where salary <20000 or location ='New York';
-- 8. Write a query to display employees whose salary is between 20,000 and 40,000.
SELECT * 
from employers 
where salary between 20000 and 40000;
-- 9. Write a query to display employees who were hired between '2021-01-01' and '2023-12-
select * 
from employers 
where experience_years between 10 and 20;
-- 10. Write a query to display employees working in IT, HR, or Finance using IN.
select * from employers where department='IT' or department='HR' or department='Finance';

-- 11. Write a query to display employees whose name starts with 'A'.
select * from employers where name like 'A%';
-- 12. Write a query to display employees whose name ends with 'n'.
select * from employers where name like '%n';
-- 13. Write a query to display employees whose name contains 'ra'.
select * from employers where name like '%ra%';
-- 14. Write a query to display employees who:
-- • Work in IT
-- • Have salary greater than 30,000
-- • And are not from 'Bangalore'
-- <> will inlcude  all other which doesn't match our variable whether it is string or int 
select * from employers where department ='Finance' and salary>30000 and location <>'Bangalore';
select * from employers where department ='Finance' and salary>30000 and location !='Bangalore';


-- 15. Write a query to display employees who:
-- • Work in HR or Finance
-- • Have salary between 25,000 and 50,000
-- • And were hired after 2022-01-0

select * from employers where department ='HR' or department ='Finance' and salary between 25000 and 50000 and experience_years>15; 

-- select * from employers where employee_id=5;
-- select * from employers where department='HR' ;