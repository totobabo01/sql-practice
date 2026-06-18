-- where절 비교 (데이터 값은 대/소문자를 구분합니다.)
select first_name, last_name, job_id from employees where job_id = 'it_prog';

select * from employees where last_name = 'King';

select * from employees where salary >= 15000 and salary < 20000;

select * from employees where hire_date = '1994-08-17';

-- 데이터의 행 제한(between, in, like)
select * from employees where salary between 15000 and salary < 20000;

-- 날짜도 between 연산 가능
select * from employees where hire_date between '1992-01-01' and '1992-12-31';

-- IN 연산자 (특정 값들과 비교할 때 사용)
select * from employees where job_id in ('IT_PROG', 'AD_VP', 'FI_MGR');

select * from employees where manager_id in (101, 102, 103);

-- LIKE 연산(지정 문자열 포함 여부)
select first_name, last_name, hire_date from employees where first_name LIKE '%t%';

-- TO_CHAR(날짜컬럼, 형태)
select first_name, last_name, hire_date from employees where to_char(hire_date, 'YY-MM-DD') like '94%';

-- IS NULL: null 값을 찾음
select * from employees where commission_pct is null;

select * from employees where commission_pct is not null;

-- and가 or보다 연산 순서가 빠름
select * from employees where (job_id = 'IT_PROG' or job_id = 'FI_MGR') and salary >= 6000;