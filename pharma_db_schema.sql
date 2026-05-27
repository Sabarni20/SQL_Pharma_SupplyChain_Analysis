/* ============================================================
   PHARMA SUPPLY CHAIN ANALYSIS - DATABASE SCHEMA
   ============================================================ */

/* Drop tables if they exist (in reverse dependency order) */

DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS batches;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS pharmacies;
DROP TABLE IF EXISTS warehouses;

/* ========================
   TABLE: warehouses
   ======================== */

CREATE TABLE warehouses (
    warehouse_id    INT PRIMARY KEY,
    warehouse_name  VARCHAR(100),
    city            VARCHAR(50),
    state           VARCHAR(50),
    max_capacity    INT
);

/* ========================
   TABLE: products
   ======================== */

CREATE TABLE products (
    product_id      INT PRIMARY KEY,
    product_name    VARCHAR(100),
    category        VARCHAR(50),
    unit_price      NUMERIC(10, 2)
);

/* ========================
   TABLE: pharmacies
   ======================== */

CREATE TABLE pharmacies (
    pharmacy_id     INT PRIMARY KEY,
    pharmacy_name   VARCHAR(100),
    city            VARCHAR(50),
    state           VARCHAR(50)
);

/* ========================
   TABLE: batches
   ======================== */

CREATE TABLE batches (
    batch_id                VARCHAR(20) PRIMARY KEY,
    product_id              INT REFERENCES products(product_id),
    warehouse_id            INT REFERENCES warehouses(warehouse_id),
    manufacture_date        DATE,
    expiry_date             DATE,
    quantity_ordered        INT,
    required_temp_celsius   NUMERIC(5, 2)
);

/* ========================
   TABLE: shipments
   ======================== */

CREATE TABLE shipments (
    shipment_id                     SERIAL PRIMARY KEY,
    batch_id                        VARCHAR(20) REFERENCES batches(batch_id),
    warehouse_id                    INT REFERENCES warehouses(warehouse_id),
    pharmacy_id                     INT REFERENCES pharmacies(pharmacy_id),
    shipment_date                   DATE,
    delivery_date                   DATE,
    actual_transit_temp_celsius     NUMERIC(5, 2),
    shipment_status                 VARCHAR(20)
);
