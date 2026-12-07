-- ### Q1.

-- 재직 중이고 휴대폰 마지막 자리가 2인 직원 중 입사일이 
-- 가장 최근인 직원 3명의 사원번호, 직원명, 전화번호, 입사일, 퇴직여부를 출력하세요.
select emp_id, emp_name, phone, HIRE_DATE, ENT_YN
from employee
where ENT_YN = 'N' and phone like '%2'
order by HIRE_DATE desc
limit 3;


-- ### Q2.

-- 재직 중인 ‘대리’들의 직원명, 직급명, 급여, 사원번호, 이메일, 전화번호, 입사일을 출력하세요.
-- 단, 급여를 기준으로 내림차순 출력하세요.
select e.emp_name, e.JOB_CODE , e.SALARY, e.EMP_NO, e.EMAIL, e.phone, e.HIRE_DATE
from employee e
where e.JOB_CODE = 'J6'
order by e.SALARY desc;







