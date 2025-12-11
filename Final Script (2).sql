--завдання 1--
select *
from employees e; 
--завдання 2--
select name, salary
from employees
where salary>50000;
--завдання 3--
select count(*) as count_users_department_10
from employees
where department_id=10;
select *
from departments d;
--завдання 4--
select distinct(department_name)
from  departments d
--завдання 5--
select department_id, count(distinct(name)) as count_worker, round(avg(salary),0) as average_salary
from employees e 
group by department_id;
--завдання 6--
select e.name, d.department_name, e.salary
from employees e
join departments d on e.department_id = d.department_id
where e.name is not null and e.salary is not null
order by salary desc
limit 1;
--завдання 7--
select d.department_name, sum(e.salary) as salary_sum
from employees e
join departments d on e.department_id = d.department_id
group by d.department_name
order by salary_sum desc;
--завдання 8--
select avg(salary) as average_salary
from employees e 
where hire_date > '2022-01-01'; 
--завдання 9--
select d.department_name, round(avg(e.salary),0) as salary_avg
from employees e
join departments d on e.department_id = d.department_id
group by d.department_name
order by salary_avg desc
limit 3;
--завдання 10 --
select d.department_name, round(avg(e.salary),0) as salary_avg
from employees e
join departments d on e.department_id = d.department_id
group by d.department_name
order by salary_avg desc
limit 1
offset 1;
--завдання 11  --
select e.name
from employees e
join departments d ON e.department_id = d.department_id
where d.department_name = 'IT'
  and e.salary in (
       select salary
        from employees
        group by salary
        having count (*) = 1);




