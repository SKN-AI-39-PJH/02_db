
/*
    select 컬럼명 (5)  -- 필수
    from 테이블 (1)  -- 필수
    where 조건절(필터링) (2)
    group by 그룹핑 (3)
    having 조건절(그룹핑에 대해 필터링) (4)
    order by 정렬기준 (6)
    limit 행수제한 (7)
*/

/*
# WHERE 행 필터링
# - 각 행별로 제시한 조건을 검사하고, TRUE인 행만 결과집합에 포함시킨다.
# WHERE 비교 연산자
-- 표현식 사이의 관계를 비교하기 위해 사용하고, 비교 결과는 논리 결과중에 하나 (TRUE/FALSE/NULL)가 됨
-- 단, 비교하는 두 컬럼 값/표현식은 서로 동일한 데이터 타입이어야 함
-- --------------------------------------------------------------------------------
-- 연산자			        설명
-- --------------------------------------------------------------------------------
-- =			            같다
-- >,<			            크다/작다
-- >=,<=		            크거나 같다/작거나 같다
-- <>,!=		            같지 않다 (^= 없음)
-- BETWEEN AND		        특정 범위에 포함되는지 비교
-- LIKE / NOT LIKE		    문자 패턴 비교
-- IS NULL / IS NOT NULL	NULL 여부 비교
-- IN / NOT IN		        비교 값 목록에 포함/미포함 되는지 여부 비교
-- --------------------------------------------------------------------------------
# WHERE 논리 연산자
-- 여러 개의 제한 조건 결과를 하나의 논리결과로 만들어 줌 (&&,|| 사용불가)
-- AND &&	여러 조건이 동시에 TRUE일 경우에만 TRUE 값 반환
-- OR ||	여러 조건들 중에 어느 하나의 조건만 TRUE이면 TRUE값 반환
-- NOT !	조건에 대한 반대값으로 반환(NULL은 예외)
-- XOR	    두 값이 같으면 거짓, 두 값이 다르면 참
*/

-- 메뉴 테이블에서
-- 가격이 10000원 미만인 메뉴의
-- 메뉴명, 가격을 조회
select menu_name, menu_price
from tbl_menu
where menu_price < 10000;

-- 메뉴 테이블에서 가격이 13000원 이상인 메뉴의
-- 메뉴코드, 메뉴명, 가격 조회
-- 가격 내림차순 정렬
select menu_code, menu_name, menu_price
from tbl_menu
where menu_price >= 13000
order by menu_price desc;

-- 메뉴 테이블에서 카테고리 코드가 10인 메뉴만 조회
-- - 카테고리 코드, 메뉴명, 가격  컬럼
-- - 메뉴명 오름차순 정렬
select category_code, menu_name, menu_price
from tbl_menu
where category_code = 10
order by menu_name asc;

-- # 메뉴 테이블에서 가격이 10,000원 이상, 20,000원 이하인
-- # 메뉴의 메뉴명, 가격, 카테고리 코드를
-- # 가격 내림차순으로 조회
select menu_name, menu_price, category_code
from tbl_menu
where 
 -- menu_price >= 10000 and menu_price <= 20000

 -- 10000원 이상 20000원 이하
 menu_price BETWEEN 10000 and 20000
order by menu_price desc; -- 7행 조회

-- 지금 조회되지 않은 14개의 행 == 반대 조건
-- -> 10000원 미만 20000원 초과
select menu_name, menu_price, category_code
from tbl_menu
where
  -- menu_price < 10000 or menu_price > 20000
 menu_price not BETWEEN 10000 and 20000

order by menu_price desc;  -- 14행

-- # 메뉴 테이블에서
-- # 카테고리 코드가 4,6,10 인 메뉴의
-- # 메뉴명, 카테고리 코드 조회
-- # 정렬: 카테고리 코드 오름차순
select menu_name, category_code
from tbl_menu
where 
--  category_code = 4 
--  or category_code = 6 
--  or category_code = 10
 category_code in (4,6,10) 
 -- in (a,b,c,...) -> (a,b,c,...) 중 일치하는 값이 있으면 True
order by category_code asc;

-- not in : ()값 빼고 나머지
select menu_name, category_code
from tbl_menu
where 
  category_code not in (4,6,10) 
order by category_code asc;

/*
# [like]
# - 문자열 패턴 검사 연산자
# - 패턴을 나타내는 기호(와일드카드)로 %, _ 를 사용한다
# '%' : 포함, 0개 이상
# '_' : 문자 1개(한 칸)
*/

-- 메뉴명이 '아'로 시작하는 행만 조회
select menu_name from tbl_menu
where menu_name like '아%';

-- 메뉴명이 '밥'로 시작하는 행만 조회
select menu_name from tbl_menu
where menu_name like '%밥';

-- 메뉴명에 '마늘'이 포함되는 행만 조회
select menu_name from tbl_menu
where menu_name like '%마늘%';

-- 메뉴명이 다섯 글자인 행만 조회
select menu_name from tbl_menu
where menu_name like '_____';

-- ===========================================
-- [NULL]
-- # DB에서 NULL == 저장된 데이터가 없다
-- # 비교 연산 '=' : 비교하는 두 값(data)이 같으면 True
-- # 카테고리 테이블에서 ref_category_code가 null인 행 조회

select * from tbl_category
where ref_category_code is not null;

-- 컬럼명 = null : 컬럼 값을 얻어와서 null 인자 비교 --> 성립 안됨
-- -> 꺼내올 값이 존재하지 않음

-- 컬럼명 is null : 컬럼이 비어(null) 있는지 확인
-- 컬럼명 is not null : 컬럼이 비어(null)있지 않으면 True


-- ===========================================


/*
# [limit]
# - 조회 결과(ResultSet)에서 지정된 크기만큼의 행만 조회
# limit n  : 0번 인덱스(1행) 부터 n행 만큼 조회
# limit offset, n : offset행 만큼 건너뛰고 n행 만큼 조회
*/

select * from tbl_menu; -- 21 행

select * from tbl_menu limit 5; -- 앞에 5행만 조회

 -- limit offset, n: offset만큼 행을 건너뛰고 n 만큼 조회
select * from tbl_menu limit 0, 5; 

select * from tbl_menu limit 5, 10; -- 6~15행 조회

select * from tbl_menu limit 20, 10; -- 21행만 조회
-- 초과된 나머지는 무시

-- [페이징 처리 시 limit를 사용]

-- 메뉴 테이블을 이용해서 메뉴판을 만든다고 하였을 때
-- 한 페이지당 메뉴 4개씩만 조회
-- 순서는 메뉴코드 역순

-- 1페이지 == 0 행 건너뛰고 4개
select * from tbl_menu
order by menu_code desc
limit 0, 4;

-- 2페이지 == 앞선 1페이지(4) 만큼 건너뛰고 4개
select * from tbl_menu
order by menu_code desc
limit 4, 4;

-- 3페이지 == 앞선 2페이지 분량(8) 만큼 건너뛰고 4개
select * from tbl_menu
order by menu_code desc
limit 8, 4;
