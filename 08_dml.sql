

-- ===================================
-- DML
-- ===================================
-- DML(Data Manipulation Language)
-- Data를 조작(삽입, 수정, 삭제, 조회)하기 위해 사용하는 언어
-- Data를 이용하려는 사용자와 DB사이의 인터페이스를 직접적으로 제공하는 언어로써 가장 많이 사용됨
-- INSERT, UPDATE, DELETE, SELECT(DQL)

# INSERT
-- 새로운 행을 추가하는 구문이다.
-- 테이블의 행의 수가 증가한다.
-- insert요청시 처리된 행의 수가 반환된다. (PyCharm에서 Service뷰-Output탭에서 확인이 가능)

# 문법
-- 1. INSERT INTO <테이블명> VALUES (입력데이터1, 입력데이터2, ... );

-- 2. INSERT INTO <테이블명>(컬럼명1,컬럼명2,...) VALUES (입력데이터1, 입력데이터2, ... );`
--      - null을 허용하는 컬럼은 생략가능하다(생략되면 null값이 대입)
--      - not null인 컬럼은 생략할 수 없다.(단, default값이 지정되면 생략가능)

-- 3. INSERT INTO <테이블명>(컬럼명1,컬럼명2,...) VALUES
--      (입력데이터1, 입력데이터2, ... ), (입력데이터1, 입력데이터2, ... ), ... ;


/*
# 행(record, row, tuple) 추가
# - 제약조건에 위배되는 컬럼값이 하나라도 있으면 추가할 수 없다.
# - not null컬럼에는 null값이 있을 수 없다.
# - pk, unique컬럼에는 중복값이 들어갈 수 없다.
# - fk컬럼 참조하는 컬럼 이외의 값을 들어갈 수 없다.
# - check컬럼 제시된 도메인외의 값을 들어갈 수 없다.
*/

-- # 문법 1. 테이블에 작성된 컬럼 순서대로 모든 값 작성
insert into tbl_menu
values(null, '바나나해장국', 9500, 4, 'Y');
-- AUTO INCREMENT가 menu_code 값을 알아서 추가
-- 자동 커밋 off -> 수동 커밋 전까지는 DB에 실제 반영 X

select * from tbl_menu;

rollback; -- 커밋되지 않는 DML 내역을 모두 삭제

select * from tbl_menu;


-- # 문법 2. 작성한 컬럼 값 제공

-- # menu_code 제외 -> 자동으로 null -> auto increment 적용
insert into
    tbl_menu(menu_price,
             orderable_status,
             menu_name,
             category_code)
values(
       6500,
       'Y',
       '카카오 죽',
       '6'
      );

select * from tbl_menu;


-- # 문법3: 대량 데이터 추가
insert into
    tbl_menu
values
    (null, '참치맛 아이스크림', 1700, 12, 'Y'),
    (null, '멸치맛 아이스크림', 1700, 12, 'Y'),
    (null, '소시지맛 커피', 2300, 8, 'Y');
    
select * from tbl_menu;
rollback;
select * from tbl_menu;


-- # =============================================
-- # update(수정)
-- # - 테이블 기존 행의 컬럼 값을 수정하는 구문
-- # - 바꾸고 싶은 컬럼 값이 존재하는 행을 잘 찾는 것이 중요
-- #   (where)
/*
    update 테이블명
    set
        컬럼명 = 수정값,
        컬럼명 = 수정값,
        ...
    where
        행 선택 조건;
*/

-- 19번 가격 1000원 인상
select * from tbl_menu
where menu_code = 19; -- 까나리코코넛쥬스 9000

update tbl_menu
set
  menu_price = menu_price + 1000 -- 여기서만 '=' 는 대입 연산
where
  menu_code = 19;

select * from tbl_menu
where menu_code = 19; 

rollback;


-- # '한식'의 가격을 모두 500원 인상
update tbl_menu
set
    menu_price = menu_price + 500
where
    category_code = (
        select category_code
        from tbl_category
        where category_name = '한식'
        );

select * from tbl_menu;
rollback;

-- 모든 행 수정
update tbl_menu
set
  menu_name = '연어볶음밥';

select * from tbl_menu;
rollback;

# =========================================
# delete (삭제)
# - 지정된 행을 삭제 (where)
/*
    delete
    from 테이블명
    where 조건;
*/

-- 21번 메뉴 삭제

delete
from tbl_menu
where menu_code = 21;

select * from tbl_menu;
rollback;

-- 21번 메뉴 빼고 삭제
delete
from tbl_menu
where menu_code < 21;

select * from tbl_menu;
rollback;


-- # ===========================================
-- # replace
-- # - insert + update  (upsert 구문)
-- # - 새로운 데이터를 테이블에 삽입할 때
-- #    pk(식별자) 컬럼 값이 중복되는 것이 없으면 insert
-- #    pk(식별자) 컬럼 값이 중복되면 update
/*
    REPLACE INTO <테이블명>
    VALUES (입력데이터1, 입력데이터2, ... );
*/

-- 100번 메뉴를 upsert -> 100번 없음 -> insert
replace into tbl_menu
values(100,
       '참기름커피',
       3000,
       8,
       'Y'); # insert

select * from tbl_menu;

-- 100번 메뉴를 upsert -> 100번 있음 -> update 처럼 보이는 동작
--  --> delete 후 다시 insert
replace into tbl_menu
values(100,
       '소주맛 커피',
       5000,
       8,
       'Y'); -- # update 모습
      -- (실제)delete 후 insert 수행 (2행 반영)

select * from tbl_menu;

rollback;

