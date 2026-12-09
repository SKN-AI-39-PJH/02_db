# SQL 학습자료 통합 정리

> 이 문서는 현재 작업 폴더의 `01_dql_select_1.sql`부터 `10_ddl.sql`, `00_intit.sql`, `practice` 실습 파일을 바탕으로 개념과 예제를 한 곳에 모은 학습 노트입니다. 문서 안의 **⭐ 중요** 표시는 여러 파일에서 반복되거나 SQL 문제 풀이의 핵심이 되는 내용입니다.

## 1. SQL과 명령어 분류

SQL(Structured Query Language)은 관계형 데이터베이스에서 데이터를 조회·조작하거나 데이터베이스 구조를 제어하는 언어입니다.

| 구분 | 역할 | 대표 명령 |
|---|---|---|
| DQL | 데이터 조회 | `SELECT` |
| DML | 행 데이터 삽입·수정·삭제 | `INSERT`, `UPDATE`, `DELETE` |
| DDL | 데이터베이스 객체 생성·변경·삭제 | `CREATE`, `ALTER`, `DROP` |
| DCL | 권한 제어 | `GRANT`, `REVOKE` |
| TCL | 트랜잭션 제어 | `COMMIT`, `ROLLBACK`, `SAVEPOINT` |

`SELECT`는 조회 언어(DQL)로 분류하지만 넓은 의미의 DML에 포함해 설명하기도 합니다.

## 2. SELECT 기본 구조와 처리 순서 ⭐ 중요

```sql
SELECT 컬럼
FROM 테이블
WHERE 행 조건
GROUP BY 그룹 기준
HAVING 그룹 조건
ORDER BY 정렬 기준
LIMIT 시작 위치, 행 수;
```

쿼리의 작성 순서와 논리적인 처리 순서는 다릅니다. 학습 자료에서 강조한 처리 순서는 다음과 같습니다.

1. `FROM`: 조회할 테이블과 관계를 정함
2. `WHERE`: 그룹화 전 개별 행을 필터링
3. `GROUP BY`: 기준 컬럼 값이 같은 행을 그룹화
4. `HAVING`: 그룹화 결과를 필터링
5. `SELECT`: 결과 컬럼과 계산식을 결정
6. `ORDER BY`: 결과 정렬
7. `LIMIT`: 결과 행 수 제한

```sql
SELECT menu_name, menu_price
FROM tbl_menu
WHERE menu_price >= 10000
ORDER BY menu_price DESC
LIMIT 5;
```

`SELECT`에서는 컬럼을 선택하거나 계산할 수 있고, `*`는 모든 컬럼을 의미합니다. `AS` 또는 공백을 이용해 결과 컬럼에 별칭을 줄 수 있습니다. 공백이 들어간 별칭은 따옴표로 감쌉니다.

```sql
SELECT menu_name AS 메뉴명,
       menu_price * 1.1 AS "부가세 포함 가격"
FROM tbl_menu;
```

`DISTINCT`는 지정한 결과 컬럼 조합에서 중복을 제거합니다. 산술연산은 `+ - * /`, 나눗셈의 몫은 MySQL의 `DIV`, 나머지는 `%` 또는 `MOD`로 구합니다. 문자열 결합은 `CONCAT()`을 사용합니다.

## 3. WHERE 행 필터링 ⭐ 중요

`WHERE`는 각 행을 조건에 따라 평가하여 조건을 만족하는 행만 남깁니다.

| 유형 | 연산자 | 의미 |
|---|---|---|
| 비교 | `=`, `>`, `<`, `>=`, `<=`, `<>`, `!=` | 값 비교 |
| 범위 | `BETWEEN a AND b` | a 이상 b 이하 |
| 목록 | `IN (...)`, `NOT IN (...)` | 목록 포함/제외 |
| 패턴 | `LIKE`, `NOT LIKE` | 문자열 패턴 검사 |
| NULL | `IS NULL`, `IS NOT NULL` | NULL 여부 검사 |

조건을 결합할 때는 `AND`, `OR`, `NOT`을 사용합니다. MySQL SQL 조건에서 `&&`, `||` 대신 표준적인 `AND`, `OR`를 익히는 것이 좋습니다.

```sql
-- 10,000원 이상 20,000원 이하
WHERE menu_price BETWEEN 10000 AND 20000

-- 카테고리가 4, 6, 10 중 하나
WHERE category_code IN (4, 6, 10)

-- 메뉴명에 '마늘' 포함
WHERE menu_name LIKE '%마늘%'
```

`LIKE` 와일드카드: `%`는 문자 0개 이상, `_`는 문자 정확히 1개입니다. 예를 들어 `LIKE '아%'`는 '아'로 시작하는 값, `LIKE '_____'`는 5글자 값과 매칭합니다.

**NULL은 값이 없거나 알려지지 않은 상태입니다.** `= NULL` 또는 `!= NULL`로 검사하지 않고 `IS NULL` / `IS NOT NULL`을 사용합니다. 논리 연산에 NULL이 섞이면 TRUE/FALSE 대신 NULL(UNKNOWN)이 나올 수도 있습니다.

## 4. 정렬과 페이징

`ORDER BY 컬럼 ASC`는 오름차순, `DESC`는 내림차순이며 방향을 생략하면 기본값은 오름차순입니다. 정렬 기준을 여러 개 쓰면 앞 기준으로 먼저 정렬하고, 같은 값 안에서 다음 기준으로 정렬합니다.

```sql
SELECT menu_name, category_code, menu_price
FROM tbl_menu
ORDER BY category_code ASC, menu_price DESC;
```

`LIMIT n`은 처음부터 n행, `LIMIT offset, n`은 offset행을 건너뛴 뒤 n행을 반환합니다. offset은 0부터 셉니다. 페이징에서는 페이지 번호가 1부터 시작할 때 보통 `offset = (페이지 번호 - 1) * 페이지당 행 수`를 사용합니다.

```sql
-- 페이지당 4개: 1페이지 offset 0, 2페이지 offset 4
SELECT * FROM tbl_menu ORDER BY menu_code DESC LIMIT 4, 4;
```

## 5. 그룹 함수, GROUP BY, HAVING ⭐ 중요

그룹 함수는 여러 행에서 하나의 요약값을 계산합니다.

| 함수 | 기능 |
|---|---|
| `SUM(col)` | NULL이 아닌 값의 합 |
| `AVG(col)` | NULL이 아닌 값의 평균 |
| `MAX(col)` / `MIN(col)` | 최댓값 / 최솟값 |
| `COUNT(*)` | 전체 행 수(NULL 포함) |
| `COUNT(col)` | 해당 컬럼이 NULL이 아닌 행 수 |

집계와 일반 컬럼을 함께 조회하려면 일반 컬럼을 `GROUP BY`에 포함해야 합니다(MySQL의 `ONLY_FULL_GROUP_BY` 설정에서 특히 중요).

```sql
SELECT category_code,
       COUNT(*) AS 메뉴수,
       SUM(menu_price) AS 가격합계,
       AVG(menu_price) AS 평균가격
FROM tbl_menu
GROUP BY category_code
HAVING COUNT(*) >= 2
ORDER BY category_code;
```

**WHERE와 HAVING의 차이:** `WHERE`는 그룹화 전에 행을 거르고, `HAVING`은 그룹화 및 집계 후 그룹을 거릅니다. 집계 함수 조건은 보통 `HAVING`에 작성합니다. `WHERE`로 먼저 불필요한 행을 걸러 집계량을 줄이는 것이 유리합니다.

## 6. JOIN: 테이블 연결 ⭐ 중요

JOIN은 관련 컬럼 값을 기준으로 여러 테이블의 행을 가로로 연결해 결과 집합(관계)을 만듭니다. `ON`에는 테이블 간 연결 조건을 둡니다. 테이블 별칭은 짧게 쓰고, 같은 이름 컬럼을 구별할 때 `별칭.컬럼명`으로 한정합니다.

```sql
SELECT m.menu_name, m.menu_price, c.category_name
FROM tbl_menu AS m
JOIN tbl_category AS c
  ON m.category_code = c.category_code;
```

| JOIN 종류 | 결과 |
|---|---|
| `INNER JOIN` (또는 `JOIN`) | 양쪽에 연결되는 행만 반환(교집합) |
| `LEFT [OUTER] JOIN` | 왼쪽 테이블의 모든 행 + 오른쪽 일치 행, 없으면 오른쪽 컬럼은 NULL |
| `RIGHT [OUTER] JOIN` | 오른쪽 테이블의 모든 행 + 왼쪽 일치 행 |
| `CROSS JOIN` | 양쪽 행의 모든 조합(카테시안 곱) |
| SELF JOIN | 한 테이블을 서로 다른 별칭으로 두 번 사용 |
| 다중 JOIN | 세 개 이상 테이블을 순서대로 연결 |

```sql
-- 부서가 없는 직원도 포함
SELECT e.emp_name, d.dept_title
FROM employee e
LEFT JOIN department d ON e.dept_code = d.dept_id;

-- 직원과 사수(같은 employee 테이블) 연결
SELECT e.emp_name AS 직원, m.emp_name AS 사수
FROM employee e
LEFT JOIN employee m ON e.manager_id = m.emp_id;
```

연결 조건을 빠뜨리면 의도치 않은 곱집합이 생길 수 있습니다. 다중 JOIN에서는 앞에서 만든 테이블 별칭만 뒤의 `ON` 조건에서 참조할 수 있으므로, 테이블과 연결 조건을 순서에 맞게 작성합니다.

자료의 설명 중 “JOIN은 가로, UNION은 세로”는 개념 기억용 표현입니다. 실제로 `UNION`은 컬럼을 아래 방향으로 이어 붙이는 것이며, 두 SELECT의 컬럼 개수와 대응되는 자료형이 맞아야 합니다.

## 7. 내장 함수와 자료형

### 자료형 요약

- 숫자: `TINYINT`, `SMALLINT`, `INT`, `BIGINT`, `FLOAT`, `DOUBLE`, `DECIMAL`. 금액처럼 정확한 소수 계산이 필요하면 `DECIMAL`이 적합합니다.
- 문자열: `CHAR(n)`은 고정 길이, `VARCHAR(n)`은 가변 길이, `TEXT`는 긴 문자열, `ENUM`은 정해진 값 중 하나를 저장합니다.
- 날짜/시간: `DATE`, `TIME`, `DATETIME`, `TIMESTAMP`, `YEAR`.

### 문자열 함수

| 함수 | 동작 |
|---|---|
| `CONCAT(a,b,...)` | 문자열 연결 |
| `CONCAT_WS(sep,...)` | 구분자를 넣어 연결 |
| `CHAR_LENGTH(s)` | 문자 수 |
| `LENGTH(s)` | 바이트 수(문자 인코딩에 따라 달라짐) |
| `BIT_LENGTH(s)` | 비트 수 |
| `INSTR(s, part)` | 부분 문자열 시작 위치, 없으면 0 |
| `LPAD` / `RPAD` | 왼쪽/오른쪽 채우기 |
| `SUBSTRING(s, start, length)` | 문자열 일부 추출 |

### 숫자·날짜·NULL 함수

- 숫자: `CEILING` 올림, `FLOOR` 내림, `ROUND` 반올림, `TRUNCATE(n, d)` 소수 자릿수 기준 버림. `RAND()`는 0 이상 1 미만 난수를 반환합니다.
- 날짜: `NOW()` 현재 날짜와 시간, `ADDDATE`/`SUBDATE` 날짜 연산, `DATEDIFF` 날짜 차이(일), `TIMEDIFF` 시간 차이, `EXTRACT` 단위 추출, `DATE_FORMAT` 날짜를 문자열로 서식화, `STR_TO_DATE` 문자열을 날짜로 변환.
- NULL/조건: `IFNULL(x, fallback)`은 x가 NULL일 때 대체값, `ISNULL(x)`는 NULL 여부, `IF(cond, a, b)`는 조건식 결과에 따라 값 선택.

`CHAR_LENGTH`와 `LENGTH`의 구분은 문자와 바이트의 차이를 묻는 문제에 자주 쓰일 수 있습니다. UTF-8에서 한글은 일반적으로 ASCII 영문보다 더 많은 바이트를 차지합니다.

## 8. 집합 연산자와 서브쿼리

집합 연산자는 두 SELECT 결과를 결합합니다. 대응되는 컬럼의 개수가 같아야 하며, 컬럼은 순서대로 대응합니다.

| 연산 | 의미 |
|---|---|
| `UNION` | 합집합, 중복 행 제거 |
| `UNION ALL` | 두 결과를 그대로 결합, 중복 유지 |
| `INTERSECT` | 교집합(사용 DBMS 지원 여부 확인) |
| 차집합 | MySQL에서는 전통적으로 LEFT JOIN + NULL 검사 등으로 표현 |

서브쿼리는 SQL 안에 포함된 SELECT입니다. 소괄호로 감싸며 결과 행 수에 맞는 연산자를 골라야 합니다.

- 단일 행·단일 값: `=`, `>`, `<` 등의 단일 값 비교 연산자
- 여러 행·단일 컬럼: `IN`, `ANY`, `ALL` 등 다중 행에 맞는 연산자
- 일반 서브쿼리: 메인 쿼리와 독립적으로 실행 가능
- 상관 서브쿼리: 메인 쿼리 행의 값을 참조해 행마다 결과가 달라짐
- 스칼라 서브쿼리: 결과가 한 값인 서브쿼리. `SELECT` 목록에서 사용 가능
- 인라인 뷰: `FROM` 절 안의 서브쿼리 결과를 테이블처럼 사용
- CTE: `WITH 이름 AS (SELECT ...)`로 이름을 붙인 임시 결과 집합

```sql
-- 민트미역국과 같은 카테고리의 메뉴
SELECT menu_name, category_code
FROM tbl_menu
WHERE category_code = (
  SELECT category_code
  FROM tbl_menu
  WHERE menu_name = '민트미역국'
);

-- 카테고리별 최고가 메뉴: 외부 행의 카테고리를 내부 쿼리가 참조
SELECT m.*
FROM tbl_menu m
WHERE m.menu_price = (
  SELECT MAX(s.menu_price)
  FROM tbl_menu s
  WHERE s.category_code = m.category_code
);
```

## 9. DML과 트랜잭션 ⭐ 중요

### INSERT, UPDATE, DELETE

```sql
INSERT INTO tbl_menu (menu_name, menu_price, category_code, orderable_status)
VALUES ('새 메뉴', 6500, 6, 'Y');

UPDATE tbl_menu
SET menu_price = menu_price + 500
WHERE menu_code = 19;

DELETE FROM tbl_menu
WHERE menu_code = 21;
```

컬럼 목록을 명시한 INSERT는 값 순서 오류를 줄이고, 생략 가능한 컬럼은 NULL 또는 기본값을 사용합니다. `UPDATE`와 `DELETE`에서 `WHERE`를 빠뜨리면 모든 행을 변경하거나 삭제할 수 있으므로 실행 전에 조건을 확인합니다. `REPLACE`는 PK/UNIQUE 충돌 시 기존 행을 삭제 후 다시 삽입하는 동작이 될 수 있습니다.

### 트랜잭션

트랜잭션은 하나의 논리 작업 단위입니다. 변경 사항을 확정하는 `COMMIT`, 확정 전 변경을 취소하는 `ROLLBACK`, 중간 지점을 지정하는 `SAVEPOINT`를 사용합니다.

```sql
START TRANSACTION;
UPDATE tbl_menu SET menu_price = menu_price + 100 WHERE menu_code = 19;
-- 확인 후 확정하거나
COMMIT;
-- 또는 취소
ROLLBACK;
```

자료는 MySQL의 자동 커밋 기본 상태를 설명하며, 연결/세션 설정에 따라 동작이 달라질 수 있습니다. DDL은 자동 커밋을 일으키는 경우가 있으므로 DML 트랜잭션 중간에 DDL을 섞지 않습니다.

## 10. DDL, 제약조건, 계정 권한 ⭐ 중요

DDL은 스키마 객체를 생성·변경·삭제합니다. `CREATE TABLE`, `ALTER TABLE`, `DROP TABLE` 등이 있습니다. 자료형, 기본값, 자동 증가, 제약조건을 테이블 정의에 지정합니다.

```sql
CREATE TABLE product (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  price INT NOT NULL DEFAULT 0,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
```

| 제약조건 | 의미 |
|---|---|
| `NOT NULL` | 값이 반드시 있어야 함 |
| `UNIQUE` | 중복값 금지 |
| `PRIMARY KEY` | 행 식별자. 테이블당 하나의 PK 제약만 가능하며 여러 컬럼으로 복합키 구성 가능. NULL 및 중복 불가 |
| `FOREIGN KEY` | 다른 테이블의 PK/UNIQUE 값을 참조해 참조 무결성 보장 |
| `CHECK` | 컬럼 값이 지정 조건을 만족해야 함 |

외래키에서 부모 행이 참조 중일 때 기본 동작은 변경/삭제 제한입니다. `ON UPDATE/DELETE SET NULL`은 자식 참조를 NULL로, `CASCADE`는 부모 변경/삭제를 자식에도 전파합니다. `SET NULL`을 쓰려면 자식 컬럼이 NULL을 허용해야 합니다.

`AUTO_INCREMENT`는 보통 숫자형 식별 컬럼에 사용합니다. `DEFAULT`는 값을 생략했을 때 적용할 값을 지정합니다. `DESC 테이블명`은 구조를 확인하고 `SHOW CREATE TABLE`은 생성 정의를 확인합니다.

계정 생성과 권한 부여 예: `CREATE USER ...`, `GRANT ... ON db.* TO ...`. 실제 운영에서는 계정·비밀번호를 안전하게 관리하고 필요한 범위의 권한만 부여합니다.

## 11. 자료에서 발견한 실습 주의점

실습 파일의 주석 설명과 SQL이 일치하지 않는 곳은 아래처럼 의도를 반영해 풀이해야 합니다.

- `practice/01_select실습(1).sql` Q1: 주석은 상위 카테고리 코드가 NULL이 아닌 조건을 요구하지만 SQL에 WHERE가 빠져 있습니다. `WHERE ref_category_code IS NOT NULL` 추가가 필요합니다.
- 같은 파일 Q4: JOIN 조건(`ON`)이 빠져 메뉴와 카테고리 연결이 되지 않습니다. 카테고리명이 필요하면 `ON m.category_code = c.category_code`가 필요합니다. 주문 불가능 메뉴 제외 조건도 `orderable_status = 'Y'`로 써야 합니다.
- 예시 수정:

```sql
SELECT c.category_name, m.category_code, m.menu_name, m.menu_price
FROM tbl_menu m
JOIN tbl_category c ON m.category_code = c.category_code
WHERE m.category_code NOT IN (8, 9, 10)
  AND m.menu_price = 13000
  AND m.orderable_status = 'Y';
```

## 12. 시험 예상 문제

### 개념·비교형

1. **⭐ SELECT의 논리적 처리 순서를 순서대로 쓰시오.**
2. **⭐ WHERE와 HAVING의 차이를 설명하고, 집계 조건은 어디에 써야 하는지 쓰시오.**
3. `COUNT(*)`와 `COUNT(컬럼)`의 차이는 무엇인가?
4. NULL을 검사할 때 `= NULL` 대신 어떤 연산자를 쓰는가?
5. `LIKE`에서 `%`와 `_`가 각각 의미하는 것은?
6. `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`의 결과 차이를 설명하시오.
7. `UNION`과 `UNION ALL`은 중복 행을 어떻게 처리하는가?
8. 일반 서브쿼리와 상관 서브쿼리의 차이를 설명하시오.
9. PK와 FK의 역할, PK가 갖는 특징을 쓰시오.
10. `COMMIT`과 `ROLLBACK`의 차이를 설명하시오.

### 쿼리 작성형

1. 가격이 10,000원 이상 20,000원 이하이고 주문 가능한 메뉴를 가격 내림차순으로 조회하시오.

```sql
SELECT menu_name, menu_price
FROM tbl_menu
WHERE menu_price BETWEEN 10000 AND 20000
  AND orderable_status = 'Y'
ORDER BY menu_price DESC;
```

2. 카테고리별 메뉴 수와 평균 가격을 구하고, 메뉴 수가 2개 이상인 그룹만 조회하시오.

```sql
SELECT category_code, COUNT(*) AS menu_count, AVG(menu_price) AS avg_price
FROM tbl_menu
GROUP BY category_code
HAVING COUNT(*) >= 2;
```

3. 직원과 부서명을 연결하되 부서가 없는 직원도 포함하시오. (LEFT JOIN)
4. 각 카테고리에서 가장 비싼 메뉴를 구하시오. (상관 서브쿼리 또는 GROUP BY와 JOIN)
5. 메뉴 가격을 수정한 뒤 결과를 확정하거나 취소하는 트랜잭션을 작성하시오.
6. 상품 테이블에 PK, NOT NULL, DEFAULT를 포함한 CREATE TABLE 문을 작성하시오.

### 특히 복습할 포인트

- **⭐ WHERE → GROUP BY → HAVING 흐름과 SELECT 처리 순서**
- **⭐ NULL은 `IS NULL`, COUNT 함수별 NULL 처리 차이**
- **⭐ INNER/OUTER JOIN에서 보존되는 테이블 방향 및 ON 연결 조건**
- **⭐ UPDATE/DELETE의 WHERE 누락 영향, COMMIT/ROLLBACK**
- **⭐ PK/FK 및 제약조건이 INSERT/UPDATE를 어떻게 제한하는지**
- 서브쿼리 결과가 단일 행인지 여러 행인지에 맞는 비교 연산자 선택
- ORDER BY 다중 기준, LIMIT offset 계산

---

*정리 범위: 현재 폴더의 SQL 강의 파일과 SELECT 실습 파일. 시험 예상은 실제 출제 정보가 아니라 반복 강조 개념과 실습 유형을 바탕으로 한 추정입니다.*
