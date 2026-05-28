# Pharma Supply Chain Analysis — SQL Project

## 📌 Project Overview

This project analyzes a **Pharmaceutical Supply Chain** database using SQL. The goal is to examine inventory, shipments, temperature compliance, and warehouse performance to help the organization make better operational decisions.

The analysis is structured across **three difficulty levels** — Basic, Intermediate, and Advanced — progressing from simple descriptive queries to complex CTEs and window functions.

---

## 🗃️ Database Schema

The database consists of **5 tables**:

```
warehouses  ──< batches >── products
                  │
              shipments >── pharmacies
```

| Table | Description |
|---|---|
| `warehouses` | Storage facilities with location and capacity details |
| `products` | Drug catalog with categories and unit prices |
| `pharmacies` | Pharmacy recipients with city and state info |
| `batches` | Manufactured product batches with expiry and temperature |
| `shipments` | Shipment records linking batches to pharmacies |

---

## 📂 Repository Structure

```
pharma-supply-chain-sql/
│
├── datasets/
│   ├── pharma_warehouses.csv
│   ├── pharma_products.csv
│   ├── pharma_pharmacies.csv
│   ├── pharma_batches.csv
│   └── pharma_shipments.csv
│
├── pharma_db_schema.sql          ← Table creation & setup
├── pharma_analysis_queries.sql   ← All SQL solutions (Basic → Advanced)
└── README.md
```

---

## ❓ Questions & Solutions

---

### 🟢 Question Set 1 — Basic (Descriptive Analytics)

---

#### Q1: Most Expensive Product
> Find the product with the highest unit price.

**Output:**

| product_name | category | unit_price |
|---|---|---|
| Humira-Flex | Immunology | 850.0 |

---

#### Q2: Warehouse Locations
> List all unique states where our warehouses are located.

**Output:**

| state |
|---|
| Delhi |
| Karnataka |
| Maharashtra |
| Tamil Nadu |
| Telangana |
| West Bengal |

---

#### Q3: Largest Orders
> Find the top 3 product batches with the highest quantity ordered.

**Output:**

| batch_id | product_id | quantity_ordered |
|---|---|---|
| BAT-LIP-021 | 4 | 32071 |
| BAT-INS-014 | 2 | 26911 |
| BAT-LIP-008 | 4 | 26898 |

---

#### Q4: Active Shipments
> Get all details for shipments that are currently 'In Transit'.

**Output:**

| shipment_id | batch_id | warehouse_id | pharmacy_id | shipment_date | actual_transit_temp_celsius | shipment_status |
|---|---|---|---|---|---|---|
| 12 | BAT-AMX-022 | 3 | 11 | 2025-06-18 | 22.4 | In Transit |
| 19 | BAT-JAN-012 | 6 | 7 | 2025-10-22 | 22.4 | In Transit |
| 24 | BAT-NEX-025 | 1 | 4 | 2025-05-29 | 22.0 | In Transit |
| 26 | BAT-CRS-013 | 1 | 5 | 2025-06-21 | 21.8 | In Transit |
| 29 | BAT-LIP-002 | 2 | 1 | 2025-12-02 | 22.0 | In Transit |

---

#### Q5: Vaccine Count
> Count the total number of batches manufactured for the 'Vaccine' category.

**Output:**

| total_vaccine_batches |
|---|
| 1 |

---

### 🟡 Question Set 2 — Intermediate (Joins & Filters)

---

#### Q1: Temperature Breaches
> Find all shipments where the actual transit temperature was higher than the required temperature. Return the batch ID, warehouse name, and the temperature difference.

**Output:**

| batch_id | warehouse_name | temp_difference |
|---|---|---|
| BAT-MET-018 | Chennai Coastal Cold-Chain | 0.8 |
| BAT-MET-018 | Chennai Coastal Cold-Chain | 0.7 |
| BAT-CRS-023 | Hyderabad Bio-Storage | 0.6 |
| BAT-SNG-017 | Bengaluru Core Depot | 0.6 |
| BAT-LIP-008 | Delhi North Depot | 0.5 |
| BAT-INS-014 | Mumbai Tech Logistics | 0.4 |
| BAT-AMX-022 | Delhi North Depot | 0.4 |
| BAT-JAN-012 | Bengaluru Core Depot | 0.4 |
| BAT-NEX-010 | Kolkata Central Hub | 0.4 |
| BAT-ZTH-015 | Chennai Coastal Cold-Chain | 0.3 |
| BAT-NEX-025 | Kolkata Central Hub | 0.3 |
| BAT-REM-016 | Delhi North Depot | 0.3 |
| BAT-MET-018 | Chennai Coastal Cold-Chain | 0.3 |
| BAT-NEX-025 | Kolkata Central Hub | 0.2 |
| BAT-JAN-019 | Kolkata Central Hub | 0.2 |

---

#### Q2: Inventory Value by Warehouse
> Calculate the total financial value of inventory stored in each warehouse (Quantity Ordered × Unit Price). Group by warehouse name and sort from highest to lowest.

**Output:**

| warehouse_name | total_inventory_value |
|---|---|
| Delhi North Depot | 25163420.5 |
| Bengaluru Core Depot | 6513958.0 |
| Kolkata Central Hub | 6044089.0 |
| Chennai Coastal Cold-Chain | 3970570.9 |
| Mumbai Tech Logistics | 3832675.5 |
| Hyderabad Bio-Storage | 2108590.6 |

---

#### Q3: Delayed Deliveries
> Find all completed shipments that took more than 2 days (48 hours) to be delivered.

**Output:**

| shipment_id | batch_id | days_taken | shipment_date | delivery_date |
|---|---|---|---|---|
| 1 | BAT-AMX-022 | 4 | 2025-07-03 | 2025-07-07 |
| 8 | BAT-LIP-008 | 4 | 2025-05-22 | 2025-05-26 |
| 25 | BAT-CRS-007 | 4 | 2025-07-20 | 2025-07-24 |
| 31 | BAT-SNG-003 | 4 | 2025-05-03 | 2025-05-07 |
| 34 | BAT-CRS-023 | 4 | 2025-08-23 | 2025-08-27 |
| 3 | BAT-LIP-004 | 3 | 2025-10-01 | 2025-10-04 |
| 4 | BAT-INS-014 | 3 | 2025-06-14 | 2025-06-17 |
| 7 | BAT-REM-016 | 3 | 2025-06-20 | 2025-06-23 |
| 11 | BAT-MET-018 | 3 | 2025-08-12 | 2025-08-15 |
| 16 | BAT-GRP-011 | 3 | 2025-06-12 | 2025-06-15 |
| 37 | BAT-JAN-012 | 3 | 2025-10-11 | 2025-10-14 |
| 40 | BAT-LIP-004 | 3 | 2025-10-02 | 2025-10-05 |

---

#### Q4: Vaccine Recipients
> List all unique pharmacies that have successfully received a 'Vaccine' shipment.

**Output:**

| pharmacy_name | city | state |
|---|---|---|
| MedPlus-Andheri | Mumbai | Maharashtra |

---

### 🔴 Question Set 3 — Advanced (CTEs, Windows & Aggregations)

---

#### Q1: Expiring Stock Risk
> Use a CTE or window function to rank warehouses based on the total quantity of products they hold that expire on or before December 31, 2026.

**Output:**

| warehouse_name | city | state | expiring_quantity | risk_rank |
|---|---|---|---|---|
| Mumbai Tech Logistics | Mumbai | Maharashtra | 26911 | 1 |
| Chennai Coastal Cold-Chain | Chennai | Tamil Nadu | 21213 | 2 |
| Delhi North Depot | Delhi | Delhi | 19335 | 3 |

---

#### Q2: Top Revenue City
> Find the pharmacy city that spent the most money buying products from us. Return the city name and the total amount spent.

**Output:**

| city | total_amount_spent |
|---|---|
| Delhi | 22044130.0 |

---

#### Q3: Warehouse Capacity Audit
> Calculate the capacity utilization percentage for each warehouse. Divide the total quantity of all its active batches by its maximum capacity limit.

**Output:**

| warehouse_name | city | max_capacity | total_active_quantity | utilization_pct |
|---|---|---|---|---|
| Chennai Coastal Cold-Chain | Chennai | 45000 | 121918 | 270.93% |
| Delhi North Depot | Delhi | 60000 | 101316 | 168.86% |
| Bengaluru Core Depot | Bengaluru | 55000 | 73981 | 134.51% |
| Mumbai Tech Logistics | Mumbai | 75000 | 72367 | 96.49% |
| Kolkata Central Hub | Kolkata | 50000 | 45933 | 91.87% |
| Hyderabad Bio-Storage | Hyderabad | 80000 | 63909 | 79.89% |

---

## 🛠️ Tools Used

- **PostgreSQL** (pgAdmin 4)
- SQL concepts: `JOIN`, `GROUP BY`, `WHERE`, `ORDER BY`, `LIMIT`, `CTE (WITH)`, `Window Functions (RANK)`, `Subqueries`, `Aggregate Functions`, `Date Arithmetic`

---

## 📊 Dataset

The dataset is custom-built for this project and includes:
- 6 warehouses across India
- 15 pharmaceutical products across 8 categories
- 25 batches and 40 shipment records
- 12 pharmacy locations across major Indian cities

---

## 🚀 How to Run

1. Open **pgAdmin 4** (or any PostgreSQL client)
2. Create a new database: `pharma_supply_chain`
3. Run `pharma_db_schema.sql` to create all tables
4. Import the CSV files from the `datasets/` folder into their respective tables
5. Run queries from `pharma_analysis_queries.sql` one section at a time

