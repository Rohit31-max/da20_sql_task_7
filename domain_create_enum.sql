--DOMAIN

--Domain-1
CREATE DOMAIN email_domain AS VARCHAR
CHECK (VALUE ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$');

--Domain-2
CREATE DOMAIN age_domain AS INT
CHECK (VALUE between 18 and 60);

--Domain-3
CREATE DOMAIN salary_domain AS DECIMAL(10,2)
CHECK (VALUE >=10000);


CREATE TABLE employees (
    emp_id serial primary key,
    name varchar,
    email email_domain UNIQUE,
    age age_domain,
    salary salary_domain
);

select * from employees 


insert into employees (name, email, age, salary) values 
('Rohit Sharma', 'rohitsharma@email.com', 30, 55000),
('Siddharth Mehra', 'sidmehra@email.com', 40, 75000),
('Kavita Joshi', 'kavitajoshi@email.com', 28, 48000),
('Manish Tiwari', 'manishtiwari@email.com', 35, 91000),
('Priya Shah','priyashah@email.com',26,62000);

select * from employees 

-- ENUM 
create type gender_enum as enum ('Male', 'Female', 'Other');

create type role_enum as enum ('Manager', 'Developer', 'HR', 'Intern');

--ENUM type by ALTER

alter table employees add column gender gender_enum;

alter table employees add column role role_enum;

select * from employees

update employees set gender = 'Male', role = 'Developer'where emp_id = 1;

update employees set gender = 'Female', role = 'HR'where emp_id in (2,4)

update employees set gender = 'Male', role = 'Manager'where emp_id = 3

update employees set gender = 'Male', role = 'Intern'where emp_id = 5

select * from employees



