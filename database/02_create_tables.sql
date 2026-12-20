-- Tạo cấu trúc 9 bảng quan hệ trong cơ sở dữ liệu datn_olist

-- 1. Bảng khách hàng
CREATE TABLE IF NOT EXISTS customers (
    customer_id              VARCHAR(50) PRIMARY KEY,
    customer_unique_id       VARCHAR(50) NOT NULL,
    customer_zip_code_prefix VARCHAR(10),
    customer_city            VARCHAR(100),
    customer_state           CHAR(2)
);

-- 2. Bảng đơn hàng
CREATE TABLE IF NOT EXISTS orders (
    order_id                      VARCHAR(50) PRIMARY KEY,
    customer_id                   VARCHAR(50) REFERENCES customers(customer_id),
    order_status                  VARCHAR(30),
    order_purchase_timestamp      TIMESTAMP,
    order_approved_at             TIMESTAMP,
    order_delivered_carrier_date  TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP
);

-- 3. Bảng sản phẩm
CREATE TABLE IF NOT EXISTS products (
    product_id                 VARCHAR(50) PRIMARY KEY,
    product_category_name      VARCHAR(100),
    product_name_lenght        INT,
    product_description_lenght INT,
    product_photos_qty         INT,
    product_weight_g           NUMERIC,
    product_length_cm          NUMERIC,
    product_height_cm          NUMERIC,
    product_width_cm           NUMERIC
);

-- 4. Bảng người bán
CREATE TABLE IF NOT EXISTS sellers (
    seller_id              VARCHAR(50) PRIMARY KEY,
    seller_zip_code_prefix VARCHAR(10),
    seller_city            VARCHAR(100),
    seller_state           CHAR(2)
);

-- 5. Bảng chi tiết đơn hàng
CREATE TABLE IF NOT EXISTS order_items (
    order_id            VARCHAR(50) REFERENCES orders(order_id),
    order_item_id       INT,
    product_id          VARCHAR(50) REFERENCES products(product_id),
    seller_id           VARCHAR(50) REFERENCES sellers(seller_id),
    shipping_limit_date TIMESTAMP,
    price               NUMERIC(10, 2),
    freight_value       NUMERIC(10, 2),
    PRIMARY KEY (order_id, order_item_id)
);

-- 6. Bảng thanh toán
CREATE TABLE IF NOT EXISTS order_payments (
    order_id             VARCHAR(50) REFERENCES orders(order_id),
    payment_sequential   INT,
    payment_type         VARCHAR(30),
    payment_installments INT,
    payment_value        NUMERIC(10, 2),
    PRIMARY KEY (order_id, payment_sequential)
);

-- 7. Bảng đánh giá
CREATE TABLE IF NOT EXISTS order_reviews (
    review_id               VARCHAR(50),
    order_id                VARCHAR(50) REFERENCES orders(order_id),
    review_score            SMALLINT CHECK (review_score BETWEEN 1 AND 5),
    review_comment_title    TEXT,
    review_comment_message  TEXT,
    review_creation_date    TIMESTAMP,
    review_answer_timestamp TIMESTAMP,
    PRIMARY KEY (review_id, order_id)
);

-- 8. Bảng đặc trưng khách hàng (tổng hợp RFM)
CREATE TABLE IF NOT EXISTS customer_features (
    customer_unique_id VARCHAR(50) PRIMARY KEY,
    recency            INT,
    frequency          INT,
    monetary           NUMERIC(12, 2),
    avg_review         NUMERIC(4, 2),
    state              CHAR(2),
    label              SMALLINT CHECK (label IN (0, 1))
);

-- 9. Bảng phân khúc khách hàng (kết quả K-Means k = 4)
CREATE TABLE IF NOT EXISTS customer_segments (
    customer_unique_id VARCHAR(50) PRIMARY KEY,
    recency            INT,
    frequency          INT,
    monetary           NUMERIC(12, 2),
    avg_review         NUMERIC(4, 2),
    state              CHAR(2),
    label              SMALLINT CHECK (label IN (0, 1)),
    cluster_raw        SMALLINT,
    segment_name       VARCHAR(120)
);
