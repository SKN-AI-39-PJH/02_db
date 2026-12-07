-- 07_dql_select_07(set,서브쿼리).sql

-- ### SET OPERATORS(집합 연산)
-- # - 두 개 이상의 select 결과(ResultSet)를 결합
-- 두 select 결과가 컬럼 수가 맞지 않으면 오류
-- 두 select 결과가 컬럼 수만 맞으면 컬럼 순서 상관없이 relation이 생성된다. 

-- UNION: 합집합

SELECT 
    menu_code,
    menu_name,
    menu_price,
    category_code,
    orderable_status
FROM
    tbl_menu
WHERE
    category_code = 10  -- 2,3,4,11,12,17
UNION
SELECT 
    menu_code,
    menu_name,
    menu_price,
    category_code,
    orderable_status
FROM
    tbl_menu
WHERE
    menu_price < 9000;  -- 1,2,3,4,10,12,13,17,21



-- INTERSECT: 교집합
SELECT 
    menu_code,
    menu_name,
    menu_price,
    category_code,
    orderable_status
FROM
    tbl_menu
WHERE
    category_code = 10  -- 2,3,4,11,12,17
INTERSECT
SELECT 
    menu_code,
    menu_name,
    menu_price,
    category_code,
    orderable_status
FROM
    tbl_menu
WHERE
    menu_price < 9000; --  1,2,3,4,10,12,13,17,21



-- UNION ALL: 합집합 + 교집합
SELECT 
    menu_code,
    menu_name,
    menu_price,
    category_code,
    orderable_status
FROM
    tbl_menu
WHERE
    category_code = 10  -- 2,3,4,11,12,17
UNION ALL
SELECT 
    menu_code,
    menu_name,
    menu_price,
    category_code,
    orderable_status
FROM
    tbl_menu
WHERE
    menu_price < 9000; --  1,2,3,4,10,12,13,17,21


-- 차집합 : MySQL에서 연산자를 제공 x -> SubQuery이용

SELECT
    a.menu_code,
    a.menu_name,
    a.menu_price,
    a.category_code,
    a.orderable_status, b.menu_code
FROM
    tbl_menu a
LEFT JOIN (SELECT  -- 1,2,3,4,10,12,13,17,21
		menu_code,
		menu_name,
		menu_price,
		category_code,
		orderable_status
	FROM
		tbl_menu
	WHERE
		menu_price < 9000) b on (a.menu_code = b.menu_code)
WHERE
    b.menu_code IS NULL;



-- ===================================
-- SUBQUERY
-- ===================================
-- 하나의 SQL문(main-query) 안에 포함되어 있는 또 다른 SQL문(sub-query)
-- 존재하지 않는 조건에 근거한 값들을 검색하고자 할때 사용.
-- 메인 쿼리가 서브 쿼리를 포함하는 종속적인 관계이다.
-- 메인 쿼리 실행중에 서브 쿼리를 실행해서 그 결과값을 다시 메인쿼리에 전달하는 방식이다.

-- # 서브쿼리(SUBQUERY) 유형
-- 1. 일반 서브쿼리
-- 2. 상관 서브쿼리
-- 3. 인라인뷰(파생테이블)

-- # 규칙
-- 서브쿼리는 반드시 소괄호로 묶어야 함 - (SELECT ... ) 형태
-- 서브쿼리는 연산자의 오른쪽에 위치 해야 함
-- 서브쿼리 내에서 order by 문법은 지원 안됨



-- 목표: 메뉴 테이블에서 '민트미역국'과 
-- 같은 카테고리의 메뉴들을 모두 조회

-- 1. 메뉴 테이블에서 '민트미역국' 카테고리 번호 조회
select category_code
from tbl_menu
where menu_name = '민트미역국'; -- 4


-- 2. '민트미역국'의 카테고리 번호(4)와 같은 메뉴 조회
select menu_name, category_code
from tbl_menu
where category_code = 4; 

-- 3. 2번 select에 1번 select를 서브쿼리로 추가
select menu_name, category_code
from tbl_menu
where category_code = (
  select category_code
  from tbl_menu
  where menu_name = '민트미역국'
); 



-- # 메뉴 테이블에서
-- # '민트미역국'보다 비싼 메뉴를
-- # 가격 내림 차순으로 조회

-- 1. '민트미역국'의 가격을 조회 (SUB)
-- 2. 메뉴 테이블에서 '민트미역국' 가격보다 비싼 메뉴만 조회
select menu_price
from tbl_menu
where menu_name = '민트미역국'; -- 15000

select *
from tbl_menu
where menu_price > (
  select menu_price
  from tbl_menu
  where menu_name = '민트미역국'
)
order by menu_price desc;


-- 다중행 단일열 서브쿼리

-- 카테고리 테이블에서
-- ref_category_code 값이 1인 카테고리 코드를 찾아
-- 메뉴 테이블에서
-- 같은 카테고리 메뉴를 모두 조회

-- 1. 카테고리 테이블에서
--    ref_category_code 값이 1인 카테고리 코드 찾기
select category_code
from tbl_category
where ref_category_code = 1; -- 4,5,6,7

-- 2. 메뉴 테이블에서
--    같은 카테고리(4,5,6,7) 메뉴를 모두 조회
select *
from tbl_menu
where category_code in (4,5,6,7);

-- 3. 2번(메인쿼리)에 1번(서브쿼리) 합치기
select * 
from tbl_menu
where category_code in (
  select category_code
  from tbl_category
  where ref_category_code = 1
);


-- # 상관서브쿼리 (상호연관)
-- 메인쿼리의 값을 서브쿼리에 주고 서브쿼리를 수행한 다음
-- 그 결과를 다시 메인쿼리로 반환하는 방식으로 수행되는 서브쿼리

-- 서브쿼리의 WHERE 절 수행을 위해서는 메인쿼리가 먼저 수행되는 구조
-- 메인쿼리 테이블의 레코드(행)에 따라 서브쿼리의 결과값도 바뀜
-- 메인 쿼리에서 처리되는 각 행의 컬럼값에 따라 응답이 달라져야 하는 경우에 유용

-- # 구분
-- 메인쿼리에 있는 것을 서브쿼리에서 가져다 쓰면 상관 서브쿼리 (블럭 잡아 단독으로 실행할수 없다.)
-- 그렇지 않고 서브쿼리가 독단적으로 사용이 되면 일반 서브쿼리


-- 메뉴테이블에서 카테고리별 가장 비싼 메뉴 조회

-- 1. 각 카테고리 별로 가장 비싼 메뉴 가격을 조회
select max(menu_price)
from tbl_menu
where category_code = 4; -- 카테고리 코드가 계속 변화함!! (주목)

-- 2. 카테고리변 가장 비싼 메뉴 조회
select * 
from tbl_menu MAIN
where MAIN.menu_price = (
  select max(SUB.menu_price)
  from tbl_menu SUB
  where SUB.category_code = MAIN.category_code
)
order by category_code asc;

-- 카테고리별 평균 금액보다 비싼 메뉴만 조회

select *
from tbl_menu MAIN
where menu_price > (
  select avg(SUB.menu_price)
  from tbl_menu SUB
  where SUB.category_code = MAIN.category_code
)
order by category_code asc;


-- # 스칼라 서브쿼리
-- # - select 절에서 사용하는 결과 값이 1개인 서브쿼리

-- 메뉴 테이블에서 
-- 모든 메뉴의 메뉴명, 카테고리 코드, 카테고리명을 조회
-- 단, 스칼라 서브쿼리 사용

select 
  MAIN.menu_name, MAIN.category_code, (
    select SUB.category_name
    from tbl_category SUB
    where SUB.category_code = MAIN.category_code
  ) as category_name
from tbl_menu MAIN;

-- ### 인라인 뷰(INLINE VIEW)
-- # - FROM절에 작성된 서브쿼리
-- # - 서브쿼리의 결과 집합(ResultSet)을 테이블 처럼 사용

select
    *
from (
    select
        m.menu_code, m.menu_name, c.category_name
    from  tbl_menu m
    join  tbl_category c
        on(m.category_code = c.category_code)
     ) menu_view
where
    category_name = '한식';
    -- category_code = 4; -- 오류 발생
    -- 왜? 서브쿼리 결광 category_code 컬럼이 없어서!

-- # 인라인뷰를 이용하여 기존 테이블의 컬럼명을 별칭으로 변경 가능
-- # (원본 테이블 컬럼명 은닉)
select
    *
from (
    select
        m.menu_code as 메뉴코드,
        m.menu_name as 메뉴명,
        c.category_name as 카테고리명
    from  tbl_menu m
    join  tbl_category c
        on(m.category_code = c.category_code)
     ) menu_view
where
    카테고리명 = '한식';



-- ### CTE(Common Table Expression)
-- # - 인라인뷰로 사용할 서브쿼리를
-- #   테이블 변수에 저장하고, 사용할 수 있게하는 문법
/* [작성법]
   with 변수명 as (서브쿼리)
   select *
   from 변수명
 */

with menu_view as (
  select
        m.menu_code as 메뉴코드,
        m.menu_name as 메뉴명,
        c.category_name as 카테고리명
    from  tbl_menu m
    join  tbl_category c
        on(m.category_code = c.category_code)
)

select
    *
from menu_view
where
    카테고리명 = '한식';


