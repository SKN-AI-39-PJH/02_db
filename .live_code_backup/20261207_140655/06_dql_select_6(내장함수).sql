-- 06_dql_select_6(내장함수).sql


-- ===================================
-- DATA TYPE
-- ===================================
/*

## 숫자형 (정수/실수)

| 자료형           | 설명                          | 예시 값           |
|------------------|-------------------------------|-------------------|
| `TINYINT`        | 1바이트 정수 (-128~127)       | 100               |
| `SMALLINT`       | 2바이트 정수                  | 30000             |
| `INT`, `INTEGER` | 4바이트 정수                  | 1,000,000         |
| `BIGINT`         | 8바이트 정수                  | 9,000,000,000     |
| `FLOAT(M,D)`     | 소수점 포함 실수 (4바이트)     | 3.14              |
| `DOUBLE`         | 더 정밀한 실수 (8바이트)       | 3.1415926535      |
| `DECIMAL(M,D)`   | 고정 소수점 숫자 (금액 표현용) | 12345.67          |

---

## 문자열형
| 자료형        | 설명                              | 예시               |
|----------------|-----------------------------------|--------------------|
| `CHAR(n)`      | 고정 길이 문자열 (n자)            | `'Y'`, `'YES'`     |
| `VARCHAR(n)`   | 가변 길이 문자열 (n자까지)        | `'Hello world'`    |
| `TEXT`         | 긴 텍스트 (최대 65,535자)         | 긴 설명글          |
| `ENUM`         | 지정된 값 중 하나만 저장 가능     | `'male'`, `'female'` |

# char 예시 : 주민등록번호, 전화번호

---

## 날짜/시간형

| 자료형       | 설명                           | 예시                    |
|--------------|--------------------------------|-------------------------|
| `DATE`       | 날짜 (YYYY-MM-DD)              | `'2025-04-18'`          |
| `TIME`       | 시간 (HH:MM:SS)                | `'14:30:00'`            |
| `DATETIME`   | 날짜 + 시간                    | `'2025-04-18 14:30:00'` |
| `TIMESTAMP`  | UNIX 타임스탬프 기반 날짜/시간 | `'2025-04-18 14:30:00'` |
| `YEAR`       | 연도 (4자리)                   | `'2025'`                |
*/

-- 테이블 구조 조회(컬럼명, 자료형, 제약조건, 추가설정)
desc tbl_menu;


/*
# 내장 함수
# - mysql dbms에 이미 구현된 함수
# - 문자형, 숫자형, 날짜형별 함수가 따로 제공
# - 반드시 반환값을 갖는다.
*/


-- ### 문자열 관련 함수
-- # ASCII: 아스키 코드 값 추출
-- # CHAR: 아스키 코드로 문자 추출

SELECT ASCII('A'), CHAR(65), CHAR(65 using utf8mb4);

-- # BIT_LENGTH: 할당된 비트 크기 반환
-- # CHAR_LENGTH: 문자열의 길이 반환
-- # LENGTH: 할당된 BYTE 크기 반환
SELECT
    BIT_LENGTH('pie'),
    CHAR_LENGTH('pie'),
    LENGTH('pie');



-- # 문자 인코딩: 컴퓨터에서 문자를 표시하는 방법
-- # UTF-8 : 아스키코드 문자는 1byte, 나머지는 3byte 표시 (mysql 차용)
-- # UTF-16 : 모든 문자를 2byte(16bit)로 표시
SELECT menu_name,
       CHAR_LENGTH(menu_name),
       LENGTH(menu_name),
       BIT_LENGTH(menu_name)
from
    tbl_menu;


-- # CONCAT: 문자열을 이어붙임
-- # CONCAT_WS: 구분자와 함께 문자열을 이어붙임
SELECT CONCAT('호랑이', '기린', '토끼');
SELECT CONCAT_WS(',', '호랑이', '기린', '토끼');
SELECT CONCAT_WS('-', '2023', '05', '31');


-- # INSTR(기준문자열, 부분(검색)문자열):
-- # - 기준 문자열에서 부분 문자열의 시작 위치 반환
select instr('사과딸기바나나', '딸기'); # 3
select instr('사과딸기바나나', '포도'); # 0 (없음)

-- # 메뉴 테이블에서 메뉴명에 '마늘'이 포함된 메뉴만 조회
select
    *
from
    tbl_menu
where
-- #     menu_name like '%마늘%';
    instr(menu_name, '마늘') > 0;

-- # LPAD: 문자열을 길이만큼 왼쪽으로 늘린 후에 빈 곳을 문자열로 채운다.
-- # RPAD: 문자열을 길이만큼 오른쪽으로 늘린 후에 빈 곳을 문자열로 채운다.
SELECT LPAD('왼쪽', 6, '@'), RPAD('오른쪽', 6 ,'@');


-- # SUBSTRING:
-- # - 시작 위치부터 길이만큼의 문자를 반환
-- # - 길이를 생략하면 시작 위치부터 끝까지 반환
SELECT
    SUBSTRING('안녕하세요 반갑습니다.', 7, 2),
    SUBSTRING('안녕하세요 반갑습니다.', 7),
    SUBSTRING('안녕하세요 반갑습니다.', INSTR('안녕하세요 반갑습니다.', '반갑'));




-- # =========================================================
-- # 숫자 관련 함수

-- # CEILING : 올림
-- # FLOOR : 내림
-- # ROUND : 반올림
-- # TRUNCATE(숫자, 소수점자리) : 버림
SELECT
    CEILING(1234.56),
    FLOOR(1234.56),
    ROUND(1234.56),
    TRUNCATE(1234.56, 0);

select
    ceiling(-1.5), # -1
    floor(-1.5),   # -2
    round(-1.5),   # -2
    truncate(-1.5, 0); # -1

select
    truncate(1234.56, 1),
    truncate(1234.56, 0),
    truncate(1234.56, -1), # 1의 자리 버림
    truncate(1234.56, -2); # 10의 자리 버림

-- # RAND: 0이상 1 미만의 실수를 구한다.
select rand(), rand(), rand();

-- # 1~45 사이 난수 1개 조회
-- # 0.0 <= x < 1.0
-- # 0.0 <= x * 45 < 45.0
-- # 1.0 <= x * 45 + 1 < 46.0
-- # 1 <= floor(x * 45 + 1) < 46.0 -> 1 ~ 45 사이 정수형 난수
select floor(rand() * 45 + 1);




-- # ====================================================
-- # 날짜 관련 함수

-- # now() : 현재시간
-- # adddate(date, 일수)
-- # subdate(date, 일수)
select
    now(),
    adddate(now(), 1),
    subdate(now(), 1),
    adddate(now(), interval 1 month ), -- # day, month, year
    subdate(now(), interval 1 month );

-- # DATEDIFF: 날짜1 - 날짜2의 일수를 반환
-- # TIMEDIFF: 시간1 - 시간2의 결과를 구함
SELECT
    DATEDIFF('2026-11-20', now()),
    TIMEDIFF('17:07:11', '13:06:10');


-- # extract(단위 from date)
-- # - date에서 해당하는 단위 추출 -> 숫자형태
-- # - 단위: year, quarter, month,
-- #    week, day, hour, minute, second, microsecond

select
    now(),
    extract(year from now()),
    extract(month from now()),
    extract(day from now());

-- # date_format(datetime, 형식문자열) -> 문자열
select
    date_format(now(), '%y/%m/%d'),
    date_format(now(), '%Y/%m/%d'),
    date_format(now(), '%h:%i');

-- # str_to_date(문자열, 형식문자열) -> datetime
select
    str_to_date('25/04/21', '%d/%m/%y'),
    str_to_date('2025/04/21', '%Y/%m/%d'),
    cast('2025/04/21' as date); -- 날짜시간형식 유추가 가능한 경우




-- # 기타함수
-- # null처리 함수 - ifnull(값, null일때 값)
-- NULL == 빈칸 (값 없음)
select
    ifnull(ref_category_code, '미지정') ref_category_code
from
    tbl_category;


-- # 삼항연산처리 - if(조건식, 참일때 값, 거짓일때 값)
select
    isnull(category_code),
    if(isnull(category_code), '미지정', category_code) category_code
from
    tbl_menu;

select
    menu_name,
    menu_price,
    if(menu_price < 10000, '싼', '비싼') price_clf
from
    tbl_menu;


select
    menu_name,
    menu_price,
    if(menu_price < 10000, '싼', '비싼') price_clf
from
    tbl_menu;



