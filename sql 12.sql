use company_db;
select*from departments;
select*from employees;
select 2+2;
select 'naja' as name;
select now();
select employee_id as id,city,salary from employees;
select distinct job_title,city from employees;
select*from employees where city = 'kochi';
select first_name,salary from employees where job_title = 'data analyst' ;
select employee_id,first_name,last_name,email,city,salary from employees where salary <40000;
select first_name,last_name from employees where hire_date > '2023-12-31';
select first_name,last_name,city from employees where city != 'chennai';
select first_name,last_name from employees where salary >80000 and department_id=30;
select first_name,last_name,city from employees where salary<50000 and city='kochi';
select employee_id from employees where first_name ='imran';
select first_name from employees where city= 'chennai' or city='kochi' or city='delhi';
select first_name from employees where city in ('chennai','kochi','delhi');
select first_name from employees where job_title in  ('data analyst' ,'accountant');
select first_name from employees where salary >100000 or hire_date <'2019-01-01';
select first_name from employees where salary between 50000 and 80000;
select first_name from employees where salary >= 50000 and salary <= 80000;


