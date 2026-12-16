USE company_db;
-- count
select count(*) as 'total rows' from employees;
select distinct job_title from employees;
select count(commission) from employees;
select count(*)emp_id from employees;
select count(distinct department_id) from employees;
select count(department_id) from employees;
select count(distinct manager_id) from employees;
select min(hire_date),max(hire_date) from employees;
select sum(salary)as 'total salary',
avg(salary) as 'avg salary',
max(salary) as 'highest salary',
min(salary)as 'lowest salary' from employees;
select round(avg(commission),0) from employees ;

-- where
select count(*) from employees where city='kochi';
select count(employee_id) from employees where manager_id=4;
select count(employee_id) from employees where department_id in (20,30);
select count(employee_id) from employees where salary>100000;
select max(salary),min(salary) from employees where job_title='data analyst';
select count(*)from employees where commission is null;
select avg(salary) from employees where hire_date>='2020-01-01';
select count(employee_id),sum(salary),avg(salary),max(salary),min(salary) from employees where city not in ('mumbai','delhi');

-- group by
-- 1.how many employees are there in each city.
select city,count(*) as total_employees from employees group by city;
-- 2.dep wise total and avg salary.
select department_id,sum(salary)as total_salary,avg(salary)from employees group by department_id;
-- 3.hig&low salary in each dep.
select department_id,max(salary)as highest_salary,min(salary) as lowest_salary from employees group by department_id;
-- 4.total.no of employees in each city-department combination.
select department_id,city,count(employee_id) as total_employees from employees group by department_id,city;
-- 5.how many employee with atleast 50k salary in each city.
select city,count(*) as no_of_employees from employees where salary>50000 group by city;
-- 6.city wise avg salary who joined after 2020.
select city,avg(salary) as avg_salary from employees where hire_date>'2020-01-01' group by city;
-- 7.top 3 cities with highest total salary.
select city,sum(salary) as hig_total_salary from employees group by city order by hig_total_salary desc limit 3;
-- 8.top 2 departments with hig avg salary (ibnoreblank).
select department_id,avg(salary) as hig_avg_salary from employees where department_id is not null group by department_id order by hig_avg_salary desc limit 2;
-- 9.display citys with al least 5 employees.
select city,count(*) from employees group by city having count(*)>=5;
-- 10.show dep with min 70k avg salary.alter
select department_id,avg(salary) as avg_salary from employees group by department_id having  avg(salary)>=70000;
-- 11.how many employees are work in 40th dep.
select department_id,count(*) from employees where department_id=40;
-- 12.city wise avg salary and emp count who joined befor 2020.
select city,avg(salary),count(*) from employees  where hire_date<'2020-01-01'group by city;
-- 13.which city has least no of employees.
select city,count(*) from employees group by city order by count(*) asc limit 1;
-- 14.
select department_id,avg(salary) from employees group by department_id order by avg(salary) asc limit 1;