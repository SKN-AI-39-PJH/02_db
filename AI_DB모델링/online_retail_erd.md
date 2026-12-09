# UCI Online Retail 쇼핑몰 ERD

```mermaid
erDiagram
    retail_customer ||..o{ retail_order : places
    retail_order ||..|{ retail_order_line : contains
    retail_product ||..o{ retail_order_line : appears_in

    retail_customer {
        int customer_id PK "고객번호"
    }
    retail_product {
        varchar stock_code PK "상품코드"
        varchar product_name "상품명"
    }
    retail_order {
        varchar invoice_no PK "주문번호"
        datetime invoice_date "주문일시"
        int customer_id FK "고객번호"
    }
    retail_order_line {
        bigint order_line_id PK "DB 자동 생성"
        varchar invoice_no FK "주문번호"
        varchar stock_code FK "상품코드"
        int quantity "수량"
        decimal unit_price "주문 당시 단가(GBP)"
    }
```

고객은 주문을 0건 이상 할 수 있고, 주문은 고객 한 명에 속합니다. 주문은 상세를 1행 이상 가지며, 각 상세는 주문 한 건과 상품 한 개를 참조합니다. 한 상품은 여러 상세에 나타날 수 있습니다.

원본에서 같은 주문에 같은 상품코드가 반복되는 경우를 확인했습니다. 주문상세의 `order_line_id`는 MySQL이 자동 생성하며, 반복 상품도 상세 행별로 저장할 수 있습니다. 주문당 상세 1행 이상은 ERD의 업무 규칙이며, SQL 샘플은 주문과 상세를 한 트랜잭션에서 함께 넣습니다.

## 원본과 추출 기준

실제 CSV 헤더는 `InvoiceNo,StockCode,Description,Quantity,InvoiceDate,UnitPrice,CustomerID,Country`입니다. `InvoiceDate`는 월/일/년 순서로 해석했습니다. `12/1/2010`은 2010년 12월 1일입니다.

전체 541,909행을 `InvoiceNo`로 먼저 묶었습니다. 주문번호가 `C`로 시작하지 않고, 상세가 2행 이상이며, 모든 상세의 수량과 단가가 양수이고 고객번호가 채워진 주문을 찾았습니다. 같은 고객의 주문 중 전체 상세를 간결하게 확인할 수 있도록 각각 원본 상세 2행인 주문 두 건을 골랐습니다.

`C`로 시작하는 취소 주문은 3,836건(9,288행)이었습니다. `CustomerID`가 비어 있는 행은 135,080개였으며, 그런 행을 하나라도 포함한 주문은 주문 전체를 제외했습니다. 수량이나 단가가 0 이하인 행이 포함된 주문도 같은 방식으로 제외했습니다. 제외 조건은 한 주문에 함께 적용될 수 있습니다.

## 선택한 원본 상세 전체

| InvoiceNo | StockCode | Description | Quantity | InvoiceDate | UnitPrice (£) | CustomerID | Country |
| --- | --- | --- | ---: | --- | ---: | ---: | --- |
| 536366 | 22633 | HAND WARMER UNION JACK | 6 | 12/1/2010 8:28 | 1.85 | 17850 | United Kingdom |
| 536366 | 22632 | HAND WARMER RED POLKA DOT | 6 | 12/1/2010 8:28 | 1.85 | 17850 | United Kingdom |
| 536372 | 22632 | HAND WARMER RED POLKA DOT | 6 | 12/1/2010 9:01 | 1.85 | 17850 | United Kingdom |
| 536372 | 22633 | HAND WARMER UNION JACK | 6 | 12/1/2010 9:01 | 1.85 | 17850 | United Kingdom |

| 주문번호 | 주문일시 | 고객번호 | 상세 행 수 | 수량 × 단가 합계 |
| --- | --- | ---: | ---: | ---: |
| 536366 | 2010-12-01 08:28:00 | 17850 | 2 | £22.20 |
| 536372 | 2010-12-01 09:01:00 | 17850 | 2 | £22.20 |

MySQL 8용 테이블 생성, 샘플 입력, 주문별 집계 SQL은 [online_retail.mysql.sql](online_retail.mysql.sql)에 있습니다. 실행할 스키마를 선택하고, 같은 이름의 샘플 테이블이 없는지 확인한 뒤 실행합니다.
