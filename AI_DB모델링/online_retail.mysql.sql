-- MySQL 8. 실행 전 사용할 스키마를 선택한다.
-- 이 스키마에 아래 이름의 테이블이 없을 때 한 번 실행한다.

CREATE TABLE retail_customer (
    customer_id INT UNSIGNED NOT NULL,
    PRIMARY KEY (customer_id)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

CREATE TABLE retail_product (
    stock_code VARCHAR(20) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    PRIMARY KEY (stock_code)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_bin;

CREATE TABLE retail_order (
    invoice_no VARCHAR(20) NOT NULL,
    invoice_date DATETIME NOT NULL,
    customer_id INT UNSIGNED NOT NULL,
    PRIMARY KEY (invoice_no),
    CONSTRAINT fk_retail_order_customer
        FOREIGN KEY (customer_id) REFERENCES retail_customer (customer_id)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_bin;

CREATE TABLE retail_order_line (
    order_line_id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    invoice_no VARCHAR(20) NOT NULL,
    stock_code VARCHAR(20) NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(12, 4) NOT NULL,
    PRIMARY KEY (order_line_id),
    CONSTRAINT fk_retail_line_order
        FOREIGN KEY (invoice_no) REFERENCES retail_order (invoice_no),
    CONSTRAINT fk_retail_line_product
        FOREIGN KEY (stock_code) REFERENCES retail_product (stock_code)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_bin;

START TRANSACTION;

INSERT INTO retail_customer (customer_id)
VALUES (17850);

INSERT INTO retail_product (stock_code, product_name)
VALUES
    ('22633', 'HAND WARMER UNION JACK'),
    ('22632', 'HAND WARMER RED POLKA DOT');

INSERT INTO retail_order (invoice_no, invoice_date, customer_id)
VALUES
    ('536366', '2010-12-01 08:28:00', 17850),
    ('536372', '2010-12-01 09:01:00', 17850);

INSERT INTO retail_order_line (invoice_no, stock_code, quantity, unit_price)
VALUES
    ('536366', '22633', 6, 1.85),
    ('536366', '22632', 6, 1.85),
    ('536372', '22632', 6, 1.85),
    ('536372', '22633', 6, 1.85);

COMMIT;

SELECT
    orders.invoice_no,
    orders.invoice_date,
    orders.customer_id,
    COUNT(order_details.order_line_id) AS detail_row_count,
    SUM(order_details.quantity * order_details.unit_price) AS total_gbp
FROM retail_order AS orders
JOIN retail_order_line AS order_details ON order_details.invoice_no = orders.invoice_no
GROUP BY orders.invoice_no, orders.invoice_date, orders.customer_id
ORDER BY orders.invoice_no;
