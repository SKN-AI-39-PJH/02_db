/*
<순서>
select 컬럼명 (5)  -- 필수
from 테이블 (1)  -- 필수
where 조건절(필터링) (2)
group by 그룹핑 (3)
having 조건절(그룹핑에 대해 필터링) (4)
order by 정렬기준 (6)
limit 행수제한 (7)

# ======================================================
# order by 절
# - 조회 결과(ResultSet)의 정렬 순서를 지정하는 구문
# - 특정 컬럼을 기준으로 삼아서 오름차순(ASC), 내림차순(DESC) 지정
# - 기준으로 삼은 컬럼이 여러 개 존재하면 그룹화된 정렬이 수행된다.
*/

-- 메뉴 테이블에서 메뉴명, 메뉴 가격을
-- 메뉴 가격 오름차순으로 조회

select menu_name, menu_price
from tbl_menu
order by menu_price asc;

-- 내림차순 조회
select menu_name, menu_price
from tbl_menu
order by menu_price desc;

-- 문자열 정렬
-- -> 유니코드 순서대로 정렬
select menu_name
from tbl_menu
order by menu_name asc;

-- 날짜/시간 정렬
-- - 정렬 기준: 과거 < 미래   
use employeedb; -- employeedb 사용

-- employee 테이블에서 이름, 입사 날짜를
-- 입사일 오름차순으로 조회
select emp_name, hire_date
from employee
order by hire_date asc;

-- menudb로 복귀
use menudb;

-- # 기준으로 삼은 컬럼이 여러 개 존재하면 그룹화된 정렬이 수행
-- # 메뉴 테이블에서
-- # 메뉴명, 카테고리코드, 가격을 조회
-- # 단, 카테고리 코드 오름차순, 가격 내림차순으로 조회
-- #  1) 카테고리 코드로 오름차순 정렬을 먼저 수행
-- #  2) 같은 카테고리 코드를 지닌 행들끼리 붙어있게됨
-- #  3) 같은 카테고리 코드를 지닌 행 내에서 가격 내림차순 정렬 수행

select menu_name, category_code, menu_price
from tbl_menu
order by 
 category_code asc,
 menu_price desc;



