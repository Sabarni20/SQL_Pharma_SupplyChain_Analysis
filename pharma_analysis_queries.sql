/* ============================================================
   PHARMA SUPPLY CHAIN ANALYSIS - SQL QUERIES
   ============================================================ */


/* ===========================
   Question Set 1 - Basic
   (Descriptive Analytics)
   =========================== */


/* Q1: Find the product with the highest unit price. */

SELECT product_name, category, unit_price
FROM products
ORDER BY unit_price DESC
LIMIT 1;


/* Q2: List all unique states where our warehouses are located. */

SELECT DISTINCT state
FROM warehouses
ORDER BY state;


/* Q3: Find the top 3 product batches with the highest quantity ordered. */

SELECT batch_id, product_id, quantity_ordered
FROM batches
ORDER BY quantity_ordered DESC
LIMIT 3;


/* Q4: Get all details for shipments that are currently 'In Transit'. */

SELECT *
FROM shipments
WHERE shipment_status = 'In Transit';


/* Q5: Count the total number of batches manufactured for the 'Vaccine' category. */

SELECT COUNT(*) AS total_vaccine_batches
FROM batches b
JOIN products p ON b.product_id = p.product_id
WHERE p.category = 'Vaccine';


/* ===========================
   Question Set 2 - Intermediate
   (Joins & Filters)
   =========================== */


/* Q1: Find all shipments where the actual transit temperature was higher than
       the required temperature.
       Return the batch ID, warehouse name, and the temperature difference. */

SELECT
    s.batch_id,
    w.warehouse_name,
    ROUND(s.actual_transit_temp_celsius - b.required_temp_celsius, 2) AS temp_difference
FROM shipments s
JOIN batches b      ON s.batch_id     = b.batch_id
JOIN warehouses w   ON s.warehouse_id = w.warehouse_id
WHERE s.actual_transit_temp_celsius > b.required_temp_celsius
ORDER BY temp_difference DESC;


/* Q2: Calculate the total financial value of inventory stored in each warehouse
       (Quantity Ordered * Unit Price).
       Group by warehouse name and sort from highest value to lowest. */

SELECT
    w.warehouse_name,
    SUM(b.quantity_ordered * p.unit_price) AS total_inventory_value
FROM batches b
JOIN warehouses w ON b.warehouse_id = w.warehouse_id
JOIN products  p ON b.product_id   = p.product_id
GROUP BY w.warehouse_name
ORDER BY total_inventory_value DESC;


/* Q3: Find all completed shipments that took more than 2 days (48 hours) to be delivered. */

SELECT
    shipment_id,
    batch_id,
    shipment_date,
    delivery_date,
    (delivery_date - shipment_date) AS days_taken
FROM shipments
WHERE shipment_status = 'Delivered'
  AND (delivery_date - shipment_date) > 2
ORDER BY days_taken DESC;


/* Q4: List all unique pharmacies that have successfully received a 'Vaccine' shipment. */

SELECT DISTINCT
    ph.pharmacy_name,
    ph.city,
    ph.state
FROM shipments s
JOIN batches  b  ON s.batch_id    = b.batch_id
JOIN products p  ON b.product_id  = p.product_id
JOIN pharmacies ph ON s.pharmacy_id = ph.pharmacy_id
WHERE p.category       = 'Vaccine'
  AND s.shipment_status = 'Delivered'
ORDER BY ph.pharmacy_name;


/* ===========================
   Question Set 3 - Advanced
   (CTEs, Windows & Aggregations)
   =========================== */


/* Q1: Use a CTE or window function to rank warehouses based on the total quantity
       of products they hold that expire on or before December 31, 2026. */

WITH expiring_stock AS (
    SELECT
        b.warehouse_id,
        SUM(b.quantity_ordered) AS expiring_quantity
    FROM batches b
    WHERE b.expiry_date <= '2026-12-31'
    GROUP BY b.warehouse_id
)
SELECT
    w.warehouse_name,
    w.city,
    w.state,
    es.expiring_quantity,
    RANK() OVER (ORDER BY es.expiring_quantity DESC) AS risk_rank
FROM expiring_stock es
JOIN warehouses w ON es.warehouse_id = w.warehouse_id
ORDER BY risk_rank;


/* Q2: Find the pharmacy city that spent the most money buying products from us.
       Return the city name and the total amount spent. */

SELECT
    ph.city,
    SUM(b.quantity_ordered * p.unit_price) AS total_amount_spent
FROM shipments s
JOIN pharmacies ph ON s.pharmacy_id = ph.pharmacy_id
JOIN batches    b  ON s.batch_id    = b.batch_id
JOIN products   p  ON b.product_id  = p.product_id
WHERE s.shipment_status = 'Delivered'
GROUP BY ph.city
ORDER BY total_amount_spent DESC
LIMIT 1;


/* Q3: Calculate the capacity utilization percentage for each warehouse.
       Divide the total quantity of all its active batches by its maximum capacity limit. */

WITH active_batch_totals AS (
    SELECT
        b.warehouse_id,
        SUM(b.quantity_ordered) AS total_active_quantity
    FROM batches b
    JOIN shipments s ON b.batch_id = s.batch_id
    WHERE s.shipment_status IN ('In Transit', 'Delivered')
    GROUP BY b.warehouse_id
)
SELECT
    w.warehouse_name,
    w.city,
    w.max_capacity,
    abt.total_active_quantity,
    ROUND(
        (abt.total_active_quantity::NUMERIC / w.max_capacity) * 100, 2
    ) AS utilization_pct
FROM active_batch_totals abt
JOIN warehouses w ON abt.warehouse_id = w.warehouse_id
ORDER BY utilization_pct DESC;


/* source: Pharma Supply Chain Analysis Project */
/* Thank You :)                                  */
