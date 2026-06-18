-- 한 줄 주석 입니다.

/*
 여러 줄 주석입니다.
 */

-- select [컬럼명] from [테이블이름]
select * from employees;

select employee_id, first_name, last_name from employees;

-- alias (컬럼명, 테이블명의 이름을 변경해서 조회합니다.)
select employee_id, first_name, last_name from employees;

-- 컬럼을 조회하는 위치에서 산술 연산을 통해 새로운 컬럼을 함께 조회하는 것이 가능
select employee_id, first_name, last_name, salary, salary + salary * 0.1 as 성과포함급여 from employees;

-- null값의 확인(숫자 0이나 공백과는 다른 개념입니다.)
select employee_id, department_id, commission_pct from employees;

-- distinct(중복 행의 제거)
select distinct department_id from employees;