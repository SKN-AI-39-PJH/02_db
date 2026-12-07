-- 테이블 별칭: 테이블명에 별칭 지정

-- 컬럼명은 실제 수행 전에 "테이블명.컬럼명"으로 변환된다
select tbl_menu.menu_code, tbl_menu.menu_name
from tbl_menu;

-- 별칭 적용
select a.menu_code, a.menu_name
from tbl_menu a;

/*
-- =============================
-- JOIN
-- =============================
-- 두 개 이상의 테이블의 레코드(행)를 연결해서 가상테이블(relation) 생성
-- 연관성을 가지고 있는 컬럼을 기준(데이터)으로 조합

# relation을 생성하는 2가지 방법
-- 1. join : 특정컬럼 기준으로 행과 행을 연결한다. (가로)
-- 2. union : 컬럼과 컬럼을 연결한다.(세로)
-- join은 두 테이블의 행사이의 공통된 데이터를 기준으로 **선을 연결해서** 새로운 하나의 행을 만든다.

# JOIN 구분
-- 1. Equi JOIN : 일반적으로 사용하는 Equality Condition(=)에 의한 조인
-- 2. Non-Equi JOIN : 동등조건(=)이 아닌 BETWEEN AND, IS NULL, IS NOT NULL, IN, NOT IN, !=  등으로 사용.

# EQUI JOIN 구분
-- 1. INNER JOIN(내부 조인) : 교집합 (일반적으로 사용하는 JOIN)
-- 2. OUTER JOIN(외부 조인) : 합집합
        -- LEFT (OUTER) JOIN (왼쪽 외부 조인)
        -- RIGHT (OUTER) JOIN (오른쪽 외부 조인)
-- 3. CROSS JOIN
-- 4. SELF JOIN(자가 조인)
-- 5. MULTIPLE JOIN(다중 조인)

*/

/*
## inner join(내부 조인)
# - 두 테이블의 교집합을 반환하는 SQL JOIN
# - == 조인에 사용될 두 테이블의 특정 컬럼 값이 같은 행만 JOIN
*/

-- tbl_menu와 tbl_category 테이블을 inner join해서 조회
select * from tbl_menu;
select * from tbl_category;

-- [inner join]
-- A 테이블에 category_code 컬럼 값과
-- B 테이블의 category_code 컬럼 값이 
-- 같은 행들을 이어 붙임 

select *
from
  tbl_menu A  inner join  tbl_category B 
  on (A.category_code = B.category_code);

-- inner join 결과물(가상 테이블 == relation) 활용

-- 메뉴명, 카테고리 코드, 카테고리명  조회
select A.menu_name, A.category_code, B.category_name
from
  tbl_menu A  inner join  tbl_category B 
  on (A.category_code = B.category_code);


-- 메뉴명, 메뉴 가격, 카테고리 코드, 카테고리명  조회
-- 단, 가격리 10000원 미만인 행만 조회
-- 가격 오름 차순으로 정렬
select A.menu_name, A.menu_price, A.category_code, B.category_name
from
  tbl_menu A  inner join  tbl_category B 
  on (A.category_code = B.category_code)
where A.menu_price < 10000
order by A.menu_price asc;

-- ## right outer join ##
-- # join 구문 기준 오른쪽에 작성된 테이블의 모든 행이
-- # relation에 포함되게 하기

-- inner join -> 21 행
select *
from
  tbl_menu A  inner join  tbl_category B 
  on (A.category_code = B.category_code);


-- right [outer] join ->
-- [outer] == 생략 가능
select *
from
  tbl_menu A right join tbl_category B 
  on (A.category_code = B.category_code)
order by menu_code asc;

-- ## left outer join ##
-- # join 구문 기준 왼쪽에 작성된 테이블의 모든 행이
-- # relation에 포함되게 하기

use employeedb;

select emp_id, emp_name, dept_code
from employee; -- 전체가 23행

select dept_id, dept_title
from department;

-- employee inner join department
select
  e.emp_id, e.emp_name, e.dept_code, 
  d.dept_id, d.dept_title
from 
  employee e join department d -- join == innner join
  on e.dept_code = d.dept_id; -- 21행(하동운, 이오리 제외)


  -- employee left [outer] join department
select
  e.emp_id, e.emp_name, e.dept_code, 
  d.dept_id, d.dept_title
from 
  employee e left join department d 
  on e.dept_code = d.dept_id; -- 21 + 2행(하동운, 이오리 포함)

  -- employee right [outer] join department
select 
  e.emp_id, e.emp_name, e.dept_code, 
  d.dept_id, d.dept_title
from
  employee e right join department d 
  on e.dept_code = d.dept_id; -- 21 + 3행 (D3, D4, D7 포함)


-- cross join(카테시안곱, 곱집합)

/* count(*) : 조회된 행의 개수 반환하는 함수 */
select count(*) from tbl_menu; -- 21행
select count(*) from tbl_category; -- 12행

select * 
from tbl_menu cross join tbl_category; -- 21 * 12 = 252행

/*
# self join
# - 하나의 테이블에서
#   한 행이 다른 행을 참조하는 관계가 있는 경우
#   같은 테이블 끼리 조인하는 것
# [tip] 똑같은 테이블이 2개 있다고 생각하면 쉬움
*/
select * from tbl_category;

select 
  child.category_code, 
  child.category_name, 
  parent.category_name "상위 카테고리"
from tbl_category child 
  join tbl_category parent
  on child.ref_category_code = parent.category_code;

-- 상위 카테고리가 '식사'인 카테고리만 조회하기
select 
  child.category_code, 
  child.category_name, 
  parent.category_name "상위 카테고리"
from tbl_category child 
  join tbl_category parent
  on child.ref_category_code = parent.category_code
where
  parent.category_name = '식사';

-- employeedb로 사용 변경
use employeedb;

-- 사번, 이름, 사수 사번, 사수 이름 조회 (self join)
-- 단, 사수가 없는 사람도 조회 결과에 포함시키기
select 
  emp.emp_id "사번", 
  emp.emp_name "이름", 
  mng.manager_id "사수 사번",
  mng.emp_name "사수 이름"
from
  employee emp
  left join employee mng
  on emp.manager_id = mng.emp_id;

/*
# multiple join(다중 조인)
# - 3개 이상의 테이블을 조인하는 것
# - join 순서가 매우 중요함
# 예시) a join b join c
#  ->  (a+b) join c
#  ->  (a+b+c)
*/

select * from employee;
select * from department;
select * from location;

select * from employee e
join department d on e.DEPT_CODE = d.DEPT_ID
join location l on  d.LOCATION_ID = l.LOCAL_CODE;

-- join 순서가 중요하다!
select * 
from employee e
join location l on d.location_id = l.local_code
join department d on e.dept_code = d.DEPT_ID;
-- Error 1054: Unknown column 'd.location_id' in 'on clause'







