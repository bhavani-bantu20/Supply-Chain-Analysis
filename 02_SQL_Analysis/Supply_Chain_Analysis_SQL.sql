SELECT 'Supply Chain Analysis' AS project_name;

SELECT
    CURRENT_USER() AS connected_user,
    @@hostname AS server_hostname,
    @@port AS server_port,
    DATABASE() AS selected_database;
    
    
USE project_supply_chain_data;

SELECT DATABASE() AS selected_database;

SHOW TABLES;
USE project_supply_chain_data;
DESCRIBE supply_chain_data;

DESCRIBE Supplier_Performance;

SELECT COUNT(*) AS total_records
FROM supply_chain_data;
SELECT COUNT(*) AS total_records
FROM Supplier_Performance;

SELECT *
FROM supply_chain_data
LIMIT 10;
SELECT *
FROM Supplier_Performance;

SELECT
    COUNT(*) AS total_records,
    COUNT(`SKU`) AS available_sku,
    COUNT(`Price`) AS available_price,
    COUNT(`Supplier name`) AS available_supplier,
    COUNT(`Inspection results`) AS available_inspection
FROM supply_chain_data;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT SKU) AS unique_skus,
    COUNT(*) - COUNT(DISTINCT SKU) AS duplicate_skus
FROM supply_chain_data;

SELECT
    COUNT(*) AS total_records,
    SUM(`Product type` IS NULL) AS missing_product_type,
    SUM(SKU IS NULL) AS missing_sku,
    SUM(Price IS NULL) AS missing_price,
    SUM(Availability IS NULL) AS missing_availability,
    SUM(`Number of products sold` IS NULL) AS missing_sold,
    SUM(`Revenue generated` IS NULL) AS missing_revenue,
    SUM(`Stock levels` IS NULL) AS missing_stock,
    SUM(`Supplier name` IS NULL) AS missing_supplier,
    SUM(`Inspection results` IS NULL) AS missing_inspection,
    SUM(`Defect rates` IS NULL) AS missing_defect_rate
FROM supply_chain_data;

SELECT
    `Product type`,
    COUNT(*) AS total_products,
    SUM(`Number of products sold`) AS total_units_sold,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY total_revenue DESC;

SELECT
    COUNT(*) AS total_records,
    SUM(`Customer demographics` IS NULL) AS missing_demographics,
    SUM(`Lead times` IS NULL) AS missing_lead_times,
    SUM(`Order quantities` IS NULL) AS missing_order_quantities,
    SUM(`Shipping times` IS NULL) AS missing_shipping_times,
    SUM(`Shipping carriers` IS NULL) AS missing_carriers,
    SUM(`Shipping costs` IS NULL) AS missing_shipping_costs,
    SUM(Location IS NULL) AS missing_location,
    SUM(`Lead time` IS NULL) AS missing_lead_time,
    SUM(`Production volumes` IS NULL) AS missing_production,
    SUM(`Manufacturing lead time` IS NULL) AS missing_manufacturing_lead,
    SUM(`Manufacturing costs` IS NULL) AS missing_manufacturing_costs,
    SUM(`Transportation modes` IS NULL) AS missing_transportation,
    SUM(Routes IS NULL) AS missing_routes,
    SUM(Costs IS NULL) AS missing_costs
FROM supply_chain_data;

SELECT COUNT(*) AS duplicate_record_groups
FROM (
    SELECT
        `Product type`,
        SKU,
        Price,
        Availability,
        `Number of products sold`,
        `Revenue generated`,
        `Customer demographics`,
        `Stock levels`,
        `Lead times`,
        `Order quantities`,
        `Shipping times`,
        `Shipping carriers`,
        `Shipping costs`,
        `Supplier name`,
        Location,
        `Lead time`,
        `Production volumes`,
        `Manufacturing lead time`,
        `Manufacturing costs`,
        `Inspection results`,
        `Defect rates`,
        `Transportation modes`,
        Routes,
        Costs
    FROM supply_chain_data
    GROUP BY
        `Product type`, SKU, Price, Availability,
        `Number of products sold`, `Revenue generated`,
        `Customer demographics`, `Stock levels`,
        `Lead times`, `Order quantities`, `Shipping times`,
        `Shipping carriers`, `Shipping costs`,
        `Supplier name`, Location, `Lead time`,
        `Production volumes`, `Manufacturing lead time`,
        `Manufacturing costs`, `Inspection results`,
        `Defect rates`, `Transportation modes`, Routes, Costs
    HAVING COUNT(*) > 1
) AS duplicates;

SELECT
    MIN(Price) AS min_price,
    MAX(Price) AS max_price,
    MIN(Availability) AS min_availability,
    MAX(Availability) AS max_availability,
    MIN(`Number of products sold`) AS min_sold,
    MAX(`Number of products sold`) AS max_sold,
    MIN(`Revenue generated`) AS min_revenue,
    MAX(`Revenue generated`) AS max_revenue,
    MIN(`Stock levels`) AS min_stock,
    MAX(`Stock levels`) AS max_stock,
    MIN(`Defect rates`) AS min_defect_rate,
    MAX(`Defect rates`) AS max_defect_rate
FROM supply_chain_data;

SELECT
    SUM(`Stock levels` = 0) AS zero_stock_records,
    SUM(`Price` <= 0) AS invalid_price_records,
    SUM(`Number of products sold` < 0) AS negative_sales_records,
    SUM(`Revenue generated` < 0) AS negative_revenue_records,
    SUM(`Availability` < 0) AS negative_availability_records,
    SUM(`Defect rates` < 0) AS negative_defect_records,
    SUM(`Defect rates` > 100) AS defect_above_100
FROM supply_chain_data;

SELECT
    SKU,
    `Product type`,
    `Stock levels`,
    Availability,
    `Number of products sold`,
    `Supplier name`
FROM supply_chain_data
WHERE `Stock levels` = 0;

SELECT
    Availability,
    COUNT(*) AS product_count,
    MIN(`Stock levels`) AS min_stock,
    MAX(`Stock levels`) AS max_stock
FROM supply_chain_data
GROUP BY Availability
ORDER BY Availability;

SELECT
    MIN(`Lead times`) AS min_lead_times,
    MAX(`Lead times`) AS max_lead_times,
    ROUND(AVG(`Lead times`), 2) AS avg_lead_times,
    MIN(`Lead time`) AS min_lead_time,
    MAX(`Lead time`) AS max_lead_time,
    ROUND(AVG(`Lead time`), 2) AS avg_lead_time
FROM supply_chain_data;


SELECT
    MIN(`Shipping times`) AS min_shipping_days,
    MAX(`Shipping times`) AS max_shipping_days,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_days,
    SUM(`Shipping times`) AS total_shipping_days
FROM supply_chain_data;

SELECT
    `Shipping carriers`,
    COUNT(*) AS total_orders,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_days,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost,
    ROUND(SUM(`Shipping costs`), 2) AS total_shipping_cost
FROM supply_chain_data
GROUP BY `Shipping carriers`
ORDER BY avg_shipping_days ASC;

SELECT
    `Transportation modes`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_days,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost,
    ROUND(SUM(`Shipping costs`), 2) AS total_shipping_cost
FROM supply_chain_data
GROUP BY `Transportation modes`
ORDER BY avg_shipping_days ASC;

SELECT
    Routes,
    COUNT(*) AS total_records,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_days,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost,
    ROUND(SUM(`Shipping costs`), 2) AS total_shipping_cost
FROM supply_chain_data
GROUP BY Routes
ORDER BY avg_shipping_days ASC;

SELECT
    `Supplier name`,
    COUNT(*) AS total_products,
    ROUND(AVG(`Lead time`), 2) AS avg_lead_time,
    ROUND(AVG(`Manufacturing lead time`), 2) AS avg_manufacturing_days,
    ROUND(AVG(`Manufacturing costs`), 2) AS avg_manufacturing_cost,
    ROUND(AVG(`Defect rates`), 2) AS avg_defect_rate
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY avg_defect_rate ASC;

SELECT
    `Inspection results`,
    COUNT(*) AS total_products,
    ROUND(AVG(`Defect rates`), 2) AS avg_defect_rate,
    ROUND(AVG(`Manufacturing costs`), 2) AS avg_manufacturing_cost
FROM supply_chain_data
GROUP BY `Inspection results`
ORDER BY total_products DESC;

SELECT
    `Product type`,
    COUNT(*) AS total_products,
    SUM(CASE WHEN `Inspection results` = 'Pass' THEN 1 ELSE 0 END) AS passed_products,
    SUM(CASE WHEN `Inspection results` = 'Fail' THEN 1 ELSE 0 END) AS failed_products,
    SUM(CASE WHEN `Inspection results` = 'Pending' THEN 1 ELSE 0 END) AS pending_products,
    ROUND(AVG(`Defect rates`), 2) AS avg_defect_rate
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY avg_defect_rate DESC;

SELECT
    `Product type`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Order quantities`), 2) AS avg_order_quantity,
    ROUND(AVG(`Production volumes`), 2) AS avg_production_volume,
    SUM(`Order quantities`) AS total_order_quantity,
    SUM(`Production volumes`) AS total_production_volume
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY total_order_quantity DESC;

SELECT
    `Product type`,
    COUNT(*) AS total_products,
    SUM(`Stock levels`) AS total_stock,
    ROUND(AVG(`Stock levels`), 2) AS avg_stock,
    MIN(`Stock levels`) AS min_stock,
    MAX(`Stock levels`) AS max_stock,
    SUM(CASE WHEN `Stock levels` = 0 THEN 1 ELSE 0 END) AS zero_stock_products
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY avg_stock DESC;

SELECT
    `Product type`,
    SUM(`Number of products sold`) AS total_units_sold,
    ROUND(AVG(`Number of products sold`), 2) AS avg_units_sold,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(AVG(`Revenue generated`), 2) AS avg_revenue
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY total_revenue DESC;

SELECT
    `Customer demographics`,
    COUNT(*) AS total_records,
    SUM(`Number of products sold`) AS total_units_sold,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(AVG(`Revenue generated`), 2) AS avg_revenue
FROM supply_chain_data
GROUP BY `Customer demographics`
ORDER BY total_revenue DESC;

SELECT
    Location,
    COUNT(*) AS total_products,
    SUM(`Number of products sold`) AS total_units_sold,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_days,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost
FROM supply_chain_data
GROUP BY Location
ORDER BY total_revenue DESC;

SELECT
    Location,
    SUM(`Number of products sold`) AS total_units_sold,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(
        SUM(`Revenue generated`) /
        NULLIF(SUM(`Number of products sold`), 0), 2
    ) AS revenue_per_unit
FROM supply_chain_data
GROUP BY Location
ORDER BY revenue_per_unit DESC;

SELECT
    `Product type`,
    ROUND(AVG(Price), 2) AS avg_product_price,
    ROUND(
        SUM(`Revenue generated`) /
        NULLIF(SUM(`Number of products sold`), 0), 2
    ) AS revenue_per_unit,
    ROUND(AVG(Price) -
        SUM(`Revenue generated`) /
        NULLIF(SUM(`Number of products sold`), 0), 2
    ) AS price_revenue_difference
FROM supply_chain_data
GROUP BY `Product type`;

SELECT
    `Product type`,
    ROUND(SUM(Price * `Number of products sold`), 2)
        AS expected_revenue,
    ROUND(SUM(`Revenue generated`), 2)
        AS actual_revenue,
    ROUND(
        SUM(Price * `Number of products sold`)
        - SUM(`Revenue generated`), 2
    ) AS revenue_difference
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY revenue_difference DESC;

SELECT
    SKU,
    `Product type`,
    Price,
    `Number of products sold`,
    `Revenue generated`,
    ROUND(
        Price * `Number of products sold`, 2
    ) AS calculated_revenue,
    ROUND(
        (Price * `Number of products sold`)
        - `Revenue generated`, 2
    ) AS revenue_difference
FROM supply_chain_data
ORDER BY revenue_difference DESC
LIMIT 10;

SELECT
    COUNT(*) AS total_records,

    SUM(
        CASE
            WHEN ABS(
                (Price * `Number of products sold`)
                - `Revenue generated`
            ) <= 0.01
            THEN 1 ELSE 0
        END
    ) AS matching_records,

    SUM(
        CASE
            WHEN ABS(
                (Price * `Number of products sold`)
                - `Revenue generated`
            ) > 0.01
            THEN 1 ELSE 0
        END
    ) AS mismatching_records,

    ROUND(
        AVG(
            ABS(
                (Price * `Number of products sold`)
                - `Revenue generated`
            )
        ), 2
    ) AS avg_absolute_difference

FROM supply_chain_data;

SELECT
    `Supplier name`,
    COUNT(*) AS total_products,
    SUM(
        CASE WHEN `Inspection results` = 'Fail'
        THEN 1 ELSE 0 END
    ) AS failed_products,
    ROUND(AVG(`Defect rates`), 2) AS avg_defect_rate,
    ROUND(MAX(`Defect rates`), 2) AS highest_defect_rate,
    ROUND(MIN(`Defect rates`), 2) AS lowest_defect_rate
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY avg_defect_rate DESC;

SELECT
    `Supplier name`,
    COUNT(*) AS total_products,
    SUM(
        CASE
            WHEN `Inspection results` = 'Fail'
            THEN 1 ELSE 0
        END
    ) AS failed_products,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN `Inspection results` = 'Fail'
                THEN 1 ELSE 0
            END
        ) / COUNT(*), 2
    ) AS failure_percentage
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY failure_percentage DESC;

SELECT
    `Shipping carriers`,
    `Transportation modes`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_days,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost
FROM supply_chain_data
GROUP BY
    `Shipping carriers`,
    `Transportation modes`
ORDER BY
    `Shipping carriers`,
    avg_shipping_days ASC;
    
    SELECT
    `Product type`,
    ROUND(SUM(`Manufacturing costs`), 2) AS total_manufacturing_cost,
    ROUND(AVG(`Manufacturing costs`), 2) AS avg_manufacturing_cost,
    ROUND(MIN(`Manufacturing costs`), 2) AS min_manufacturing_cost,
    ROUND(MAX(`Manufacturing costs`), 2) AS max_manufacturing_cost
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY total_manufacturing_cost DESC;

SELECT
    `Product type`,
    SUM(`Production volumes`) AS total_production,
    SUM(`Number of products sold`) AS total_units_sold,
    SUM(`Production volumes`)
        - SUM(`Number of products sold`) AS production_sales_gap,
    ROUND(
        100.0 * SUM(`Number of products sold`)
        / NULLIF(SUM(`Production volumes`), 0), 2
    ) AS sales_to_production_percentage
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY production_sales_gap DESC;

SELECT
    `Product type`,
    SUM(`Order quantities`) AS total_order_quantity,
    SUM(`Number of products sold`) AS total_units_sold,
    SUM(`Order quantities`)
        - SUM(`Number of products sold`) AS order_sales_gap,
    ROUND(
        100.0 * SUM(`Number of products sold`)
        / NULLIF(SUM(`Order quantities`), 0), 2
    ) AS sales_to_order_percentage
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY order_sales_gap DESC;

SELECT
    `Product type`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Order quantities`), 2) AS avg_order_quantity,
    ROUND(AVG(`Number of products sold`), 2) AS avg_units_sold,
    ROUND(
        AVG(`Number of products sold`)
        - AVG(`Order quantities`), 2
    ) AS avg_sales_order_gap
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY avg_sales_order_gap DESC;

SELECT
    `Product type`,
    SUM(`Stock levels`) AS total_stock,
    SUM(`Number of products sold`) AS total_units_sold,
    ROUND(
        SUM(`Stock levels`)
        / NULLIF(SUM(`Number of products sold`), 0) * 100,
        2
    ) AS stock_to_sales_percentage
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY stock_to_sales_percentage ASC;

SELECT
    `Product type`,
    SUM(`Production volumes`) AS total_production,
    SUM(`Stock levels`) AS total_stock,
    ROUND(
        100.0 * SUM(`Stock levels`)
        / NULLIF(SUM(`Production volumes`), 0), 2
    ) AS stock_to_production_percentage
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY stock_to_production_percentage ASC;

SELECT
    `Product type`,
    SUM(`Revenue generated`) AS total_revenue,
    ROUND(
        100.0 * SUM(`Revenue generated`)
        / (SELECT SUM(`Revenue generated`)
           FROM supply_chain_data), 2
    ) AS revenue_contribution_percentage
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY total_revenue DESC;

SELECT
    SKU,
    `Product type`,
    `Number of products sold`,
    `Revenue generated`,
    `Stock levels`,
    `Supplier name`
FROM supply_chain_data
ORDER BY `Revenue generated` DESC
LIMIT 10;

SELECT
    SKU,
    `Product type`,
    `Number of products sold`,
    `Revenue generated`,
    `Stock levels`,
    `Supplier name`
FROM supply_chain_data
ORDER BY `Revenue generated` ASC
LIMIT 10;

SELECT
    SKU,
    `Product type`,
    `Number of products sold`,
    `Revenue generated`,
    ROUND(
        `Revenue generated`
        / NULLIF(`Number of products sold`, 0), 2
    ) AS revenue_per_unit,
    `Price`,
    `Stock levels`
FROM supply_chain_data
ORDER BY revenue_per_unit ASC
LIMIT 10;

SELECT
    SKU,
    `Product type`,
    `Number of products sold`,
    `Revenue generated`,
    ROUND(
        `Revenue generated`
        / NULLIF(`Number of products sold`, 0), 2
    ) AS revenue_per_unit,
    `Price`,
    `Stock levels`
FROM supply_chain_data
ORDER BY revenue_per_unit DESC
LIMIT 10;

SELECT
    SKU,
    `Product type`,
    `Supplier name`,
    `Defect rates`,
    `Inspection results`,
    `Number of products sold`,
    `Stock levels`
FROM supply_chain_data
ORDER BY `Defect rates` DESC
LIMIT 10;

SELECT
    SKU,
    `Product type`,
    `Supplier name`,
    `Defect rates`,
    `Inspection results`,
    `Number of products sold`,
    `Stock levels`
FROM supply_chain_data
ORDER BY `Defect rates` ASC
LIMIT 10;

SELECT
    `Supplier name`,
    `Inspection results`,
    COUNT(*) AS product_count,
    ROUND(AVG(`Defect rates`), 2) AS avg_defect_rate
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Inspection results`
ORDER BY
    `Supplier name`,
    `Inspection results`;
    
    SELECT
    `Supplier name`,
    COUNT(*) AS total_records,

    SUM(CASE
        WHEN `Inspection results` = 'Pass'
        THEN 1 ELSE 0
    END) AS passed_records,

    SUM(CASE
        WHEN `Inspection results` = 'Fail'
        THEN 1 ELSE 0
    END) AS failed_records,

    SUM(CASE
        WHEN `Inspection results` = 'Pending'
        THEN 1 ELSE 0
    END) AS pending_records,

    ROUND(
        100.0 * SUM(CASE
            WHEN `Inspection results` = 'Pass'
            THEN 1 ELSE 0
        END) / COUNT(*), 2
    ) AS pass_percentage,

    ROUND(
        100.0 * SUM(CASE
            WHEN `Inspection results` = 'Fail'
            THEN 1 ELSE 0
        END) / COUNT(*), 2
    ) AS fail_percentage,

    ROUND(
        100.0 * SUM(CASE
            WHEN `Inspection results` = 'Pending'
            THEN 1 ELSE 0
        END) / COUNT(*), 2
    ) AS pending_percentage

FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY fail_percentage DESC;

SELECT
    `Supplier name`,
    COUNT(*) AS total_products,
    SUM(`Number of products sold`) AS total_units_sold,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(AVG(`Revenue generated`), 2) AS avg_revenue_per_product
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY total_revenue DESC;

SELECT
    `Supplier name`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_days,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost,
    ROUND(AVG(`Lead times`), 2) AS avg_lead_times,
    ROUND(AVG(`Lead time`), 2) AS avg_lead_time
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY avg_shipping_days ASC;

SELECT
    `Supplier name`,
    COUNT(*) AS total_records,
    ROUND(SUM(`Manufacturing costs`), 2) AS total_manufacturing_cost,
    ROUND(AVG(`Manufacturing costs`), 2) AS avg_manufacturing_cost,
    ROUND(AVG(`Manufacturing lead time`), 2) AS avg_manufacturing_days
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY avg_manufacturing_cost ASC;

SELECT
    `Supplier name`,
    COUNT(*) AS total_records,
    SUM(`Production volumes`) AS total_production,
    ROUND(AVG(`Production volumes`), 2) AS avg_production_volume,
    SUM(`Number of products sold`) AS total_units_sold
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY total_production DESC;

SELECT
    `Supplier name`,
    COUNT(*) AS total_products,
    SUM(`Stock levels`) AS total_stock,
    ROUND(AVG(`Stock levels`), 2) AS avg_stock,
    MIN(`Stock levels`) AS minimum_stock,
    MAX(`Stock levels`) AS maximum_stock
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY total_stock DESC;

SELECT
    `Supplier name`,
    COUNT(*) AS total_records,
    SUM(
        CASE
            WHEN `Defect rates` > 3 THEN 1
            ELSE 0
        END
    ) AS high_defect_records,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN `Defect rates` > 3 THEN 1
                ELSE 0
            END
        ) / COUNT(*), 2
    ) AS high_defect_percentage,
    ROUND(AVG(`Defect rates`), 2) AS avg_defect_rate
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY high_defect_percentage DESC;


SELECT
    `Supplier name`,
    SUM(`Number of products sold`) AS total_units_sold,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(
        SUM(`Revenue generated`)
        / NULLIF(SUM(`Number of products sold`), 0), 2
    ) AS revenue_per_unit
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY revenue_per_unit DESC;

SELECT
    `Supplier name`,
    `Transportation modes`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_days,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Transportation modes`
ORDER BY
    `Supplier name`,
    total_records DESC;
    
    SELECT
    `Supplier name`,
    `Product type`,
    COUNT(*) AS total_records,
    SUM(`Number of products sold`) AS total_units_sold,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(AVG(`Defect rates`), 2) AS avg_defect_rate
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Product type`
ORDER BY
    `Supplier name`,
    total_revenue DESC;
    
    SELECT
    `Product type`,
    `Supplier name`,
    COUNT(*) AS total_records,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(AVG(`Defect rates`), 2) AS avg_defect_rate,
    RANK() OVER (
        PARTITION BY `Product type`
        ORDER BY SUM(`Revenue generated`) DESC
    ) AS revenue_rank
FROM supply_chain_data
GROUP BY
    `Product type`,
    `Supplier name`
ORDER BY
    `Product type`,
    revenue_rank;
    
    SELECT
    `Product type`,
    `Supplier name`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Defect rates`), 2) AS avg_defect_rate,
    RANK() OVER (
        PARTITION BY `Product type`
        ORDER BY AVG(`Defect rates`) ASC
    ) AS quality_rank
FROM supply_chain_data
GROUP BY
    `Product type`,
    `Supplier name`
ORDER BY
    `Product type`,
    quality_rank;
    
    WITH supplier_metrics AS (
    SELECT
        `Supplier name`,
        ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
        ROUND(AVG(`Defect rates`), 2) AS avg_defect_rate
    FROM supply_chain_data
    GROUP BY `Supplier name`
),
supplier_ranking AS (
    SELECT
        *,
        RANK() OVER (
            ORDER BY total_revenue DESC
        ) AS revenue_rank,
        RANK() OVER (
            ORDER BY avg_defect_rate ASC
        ) AS quality_rank
    FROM supplier_metrics
)
SELECT
    `Supplier name`,
    total_revenue,
    avg_defect_rate,
    revenue_rank,
    quality_rank
FROM supplier_ranking
ORDER BY revenue_rank;

WITH supplier_metrics AS (
    SELECT
        `Supplier name`,
        ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
        ROUND(AVG(`Defect rates`), 2) AS avg_defect_rate
    FROM supply_chain_data
    GROUP BY `Supplier name`
),
rankings AS (
    SELECT
        *,
        RANK() OVER (
            ORDER BY total_revenue DESC
        ) AS revenue_rank,
        RANK() OVER (
            ORDER BY avg_defect_rate ASC
        ) AS quality_rank
    FROM supplier_metrics
)
SELECT
    `Supplier name`,
    total_revenue,
    avg_defect_rate,
    revenue_rank,
    quality_rank,
    (revenue_rank + quality_rank) AS combined_rank_score
FROM rankings
ORDER BY combined_rank_score ASC;

SELECT
    `Supplier name`,
    COUNT(*) AS total_records,
    SUM(`Number of products sold`) AS total_units_sold,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(AVG(`Defect rates`), 2) AS avg_defect_rate,
    SUM(
        CASE
            WHEN `Inspection results` = 'Fail' THEN 1
            ELSE 0
        END
    ) AS failed_inspections,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_days,
    ROUND(AVG(`Manufacturing costs`), 2) AS avg_manufacturing_cost
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY total_revenue DESC;

SELECT
    `Supplier name`,
    COUNT(*) AS total_records,
    SUM(
        CASE
            WHEN `Inspection results` = 'Fail' THEN 1
            ELSE 0
        END
    ) AS failed_inspections,
    ROUND(
        SUM(
            CASE
                WHEN `Inspection results` = 'Fail' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS failure_percentage
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY failure_percentage DESC;

SELECT
    `Supplier name`,
    COUNT(*) AS total_records,
    SUM(
        CASE
            WHEN `Inspection results` = 'Pending' THEN 1
            ELSE 0
        END
    ) AS pending_inspections,
    ROUND(
        SUM(
            CASE
                WHEN `Inspection results` = 'Pending' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS pending_percentage
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY pending_percentage DESC;

SELECT
    `Supplier name`,
    COUNT(*) AS total_records,
    SUM(
        CASE
            WHEN `Inspection results` = 'Pass' THEN 1
            ELSE 0
        END
    ) AS passed_inspections,
    ROUND(
        SUM(
            CASE
                WHEN `Inspection results` = 'Pass' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS pass_percentage
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY pass_percentage DESC;

SELECT
    `Product type`,
    COUNT(*) AS total_records,
    SUM(CASE WHEN `Inspection results` = 'Pass' THEN 1 ELSE 0 END) AS passed,
    SUM(CASE WHEN `Inspection results` = 'Fail' THEN 1 ELSE 0 END) AS failed,
    SUM(CASE WHEN `Inspection results` = 'Pending' THEN 1 ELSE 0 END) AS pending,
    ROUND(
        SUM(CASE WHEN `Inspection results` = 'Pass' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS pass_percentage,
    ROUND(
        SUM(CASE WHEN `Inspection results` = 'Fail' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS fail_percentage,
    ROUND(
        SUM(CASE WHEN `Inspection results` = 'Pending' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS pending_percentage
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY fail_percentage DESC;

SELECT
    `Product type`,
    `Inspection results`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Defect rates`), 2) AS avg_defect_rate,
    ROUND(MIN(`Defect rates`), 2) AS min_defect_rate,
    ROUND(MAX(`Defect rates`), 2) AS max_defect_rate
FROM supply_chain_data
GROUP BY
    `Product type`,
    `Inspection results`
ORDER BY
    `Product type`,
    `Inspection results`;
    
    SELECT
    `Inspection results`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Defect rates`), 2) AS avg_defect_rate,
    ROUND(MIN(`Defect rates`), 2) AS min_defect_rate,
    ROUND(MAX(`Defect rates`), 2) AS max_defect_rate
FROM supply_chain_data
GROUP BY `Inspection results`
ORDER BY avg_defect_rate DESC;

SELECT
    SKU,
    `Product type`,
    `Supplier name`,
    `Inspection results`,
    `Defect rates`,
    `Number of products sold`
FROM supply_chain_data
WHERE
    (`Inspection results` = 'Pass' AND `Defect rates` > 3)
    OR
    (`Inspection results` = 'Fail' AND `Defect rates` < 1)
ORDER BY `Defect rates`;

SELECT
    `Transportation modes`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_days,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost,
    ROUND(
        MIN(`Shipping costs`), 2
    ) AS min_shipping_cost,
    ROUND(
        MAX(`Shipping costs`), 2
    ) AS max_shipping_cost
FROM supply_chain_data
GROUP BY `Transportation modes`
ORDER BY avg_shipping_days;

SELECT
    `Transportation modes`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_days,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost,
    ROUND(
        AVG(`Shipping costs`) /
        NULLIF(AVG(`Shipping times`), 0),
        3
    ) AS cost_per_shipping_day
FROM supply_chain_data
GROUP BY `Transportation modes`
ORDER BY cost_per_shipping_day ASC;

SELECT
    `Routes`,
    `Transportation modes`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_days,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost
FROM supply_chain_data
GROUP BY
    `Routes`,
    `Transportation modes`
ORDER BY
    `Routes`,
    avg_shipping_days;
    
    SELECT
    `Routes`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_days,
    ROUND(MIN(`Shipping times`), 2) AS min_shipping_days,
    ROUND(MAX(`Shipping times`), 2) AS max_shipping_days,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost,
    ROUND(SUM(`Shipping costs`), 2) AS total_shipping_cost
FROM supply_chain_data
GROUP BY `Routes`
ORDER BY avg_shipping_days;

SELECT
    `Routes`,
    ROUND(SUM(`Shipping costs`), 2) AS total_shipping_cost,
    ROUND(
        SUM(`Shipping costs`) * 100.0 /
        (SELECT SUM(`Shipping costs`)
         FROM supply_chain_data),
        2
    ) AS cost_contribution_percentage
FROM supply_chain_data
GROUP BY `Routes`
ORDER BY cost_contribution_percentage DESC;

SELECT
    `Routes`,
    `Shipping carriers`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_days,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost
FROM supply_chain_data
GROUP BY
    `Routes`,
    `Shipping carriers`
ORDER BY
    `Routes`,
    avg_shipping_days;
    
    SELECT
    `Shipping carriers`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_days,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost,
    ROUND(SUM(`Shipping costs`), 2) AS total_shipping_cost,
    RANK() OVER (
        ORDER BY AVG(`Shipping times`) ASC
    ) AS speed_rank,
    RANK() OVER (
        ORDER BY AVG(`Shipping costs`) ASC
    ) AS cost_rank
FROM supply_chain_data
GROUP BY `Shipping carriers`
ORDER BY speed_rank;

SELECT
    `Product type`,
    `Transportation modes`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_days,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost,
    ROUND(SUM(`Shipping costs`), 2) AS total_shipping_cost
FROM supply_chain_data
GROUP BY
    `Product type`,
    `Transportation modes`
ORDER BY
    `Product type`,
    avg_shipping_days;
    
    SELECT
    `Product type`,
    `Shipping carriers`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_days,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost,
    ROUND(SUM(`Shipping costs`), 2) AS total_shipping_cost
FROM supply_chain_data
GROUP BY
    `Product type`,
    `Shipping carriers`
ORDER BY
    `Product type`,
    avg_shipping_days;
    
    SELECT
    `Location`,
    `Product type`,
    COUNT(*) AS total_records,
    SUM(`Number of products sold`) AS total_units_sold,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(AVG(`Revenue generated`), 2) AS avg_revenue
FROM supply_chain_data
GROUP BY
    `Location`,
    `Product type`
ORDER BY
    `Location`,
    total_revenue DESC;
    
    SELECT
    `Location`,
    `Product type`,
    SUM(`Number of products sold`) AS total_units_sold,
    ROUND(
        SUM(`Number of products sold`) * 100.0 /
        SUM(SUM(`Number of products sold`)) OVER (
            PARTITION BY `Location`
        ),
        2
    ) AS sales_contribution_percent
FROM supply_chain_data
GROUP BY
    `Location`,
    `Product type`
ORDER BY
    `Location`,
    sales_contribution_percent DESC;
    
    SELECT
    `Location`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Price`), 2) AS avg_product_price,
    ROUND(
        SUM(`Revenue generated`) /
        NULLIF(SUM(`Number of products sold`), 0),
        2
    ) AS revenue_per_unit
FROM supply_chain_data
GROUP BY `Location`
ORDER BY revenue_per_unit DESC;

SELECT
    `Location`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_days,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost,
    ROUND(SUM(`Shipping costs`), 2) AS total_shipping_cost
FROM supply_chain_data
GROUP BY `Location`
ORDER BY avg_shipping_days;

SELECT
    `Location`,
    `Supplier name`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Defect rates`), 2) AS avg_defect_rate,
    ROUND(AVG(`Manufacturing costs`), 2) AS avg_manufacturing_cost,
    ROUND(AVG(`Lead times`), 2) AS avg_lead_time
FROM supply_chain_data
GROUP BY
    `Location`,
    `Supplier name`
ORDER BY
    `Location`,
    avg_defect_rate;
    
    SELECT
    `Location`,
    `Inspection results`,
    COUNT(*) AS total_records,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (PARTITION BY `Location`),
        2
    ) AS status_percentage
FROM supply_chain_data
GROUP BY
    `Location`,
    `Inspection results`
ORDER BY
    `Location`,
    total_records DESC;
    
    SELECT
    `Location`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Defect rates`), 2) AS avg_defect_rate,
    ROUND(MAX(`Defect rates`), 2) AS max_defect_rate,
    ROUND(MIN(`Defect rates`), 2) AS min_defect_rate
FROM supply_chain_data
GROUP BY `Location`
ORDER BY avg_defect_rate DESC;

SELECT
    `Location`,
    SUM(`Production volumes`) AS total_production,
    SUM(`Number of products sold`) AS total_units_sold,
    SUM(`Production volumes`) -
    SUM(`Number of products sold`) AS production_sales_gap,
    ROUND(
        SUM(`Number of products sold`) * 100.0 /
        NULLIF(SUM(`Production volumes`), 0),
        2
    ) AS sales_to_production_percent
FROM supply_chain_data
GROUP BY `Location`
ORDER BY sales_to_production_percent DESC;

SELECT
    `Location`,
    COUNT(*) AS total_records,
    SUM(`Stock levels`) AS total_stock,
    ROUND(AVG(`Stock levels`), 2) AS avg_stock,
    MIN(`Stock levels`) AS min_stock,
    MAX(`Stock levels`) AS max_stock,
    SUM(CASE WHEN `Stock levels` = 0 THEN 1 ELSE 0 END) AS zero_stock_records
FROM supply_chain_data
GROUP BY `Location`
ORDER BY avg_stock DESC;

SELECT
    `Location`,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(
        SUM(`Revenue generated`) * 100.0 /
        SUM(SUM(`Revenue generated`)) OVER (),
        2
    ) AS revenue_contribution_percent
FROM supply_chain_data
GROUP BY `Location`
ORDER BY total_revenue DESC;

SELECT
    `Location`,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(SUM(`Manufacturing costs`), 2) AS total_manufacturing_cost,
    ROUND(
        SUM(`Revenue generated`) -
        SUM(`Manufacturing costs`), 2
    ) AS revenue_minus_manufacturing_cost
FROM supply_chain_data
GROUP BY `Location`
ORDER BY revenue_minus_manufacturing_cost DESC;

SELECT
    `Location`,
    ROUND(SUM(`Manufacturing costs`), 2) AS total_manufacturing_cost,
    ROUND(SUM(`Shipping costs`), 2) AS total_shipping_cost,
    ROUND(
        SUM(`Manufacturing costs`) +
        SUM(`Shipping costs`), 2
    ) AS combined_recorded_cost
FROM supply_chain_data
GROUP BY `Location`
ORDER BY combined_recorded_cost DESC;

SELECT
    `Location`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Manufacturing costs`), 2) AS avg_manufacturing_cost,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost,
    ROUND(
        AVG(`Manufacturing costs` + `Shipping costs`),
        2
    ) AS avg_combined_cost
FROM supply_chain_data
GROUP BY `Location`
ORDER BY avg_combined_cost DESC;

SELECT
    `Location`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Order quantities`), 2) AS avg_order_quantity,
    ROUND(AVG(`Number of products sold`), 2) AS avg_units_sold,
    ROUND(
        AVG(`Number of products sold`) -
        AVG(`Order quantities`), 2
    ) AS avg_sales_order_gap
FROM supply_chain_data
GROUP BY `Location`
ORDER BY avg_sales_order_gap DESC;

SELECT
    `Location`,
    SUM(`Stock levels`) AS total_stock,
    SUM(`Number of products sold`) AS total_units_sold,
    ROUND(
        SUM(`Stock levels`) * 100.0 /
        NULLIF(SUM(`Number of products sold`), 0),
        2
    ) AS stock_to_sales_percent
FROM supply_chain_data
GROUP BY `Location`
ORDER BY stock_to_sales_percent DESC;

SELECT
    `Location`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Lead times`), 2) AS avg_lead_times,
    ROUND(AVG(`Lead time`), 2) AS avg_lead_time,
    ROUND(AVG(`Manufacturing lead time`), 2) AS avg_manufacturing_lead_time
FROM supply_chain_data
GROUP BY `Location`
ORDER BY avg_lead_times;

SELECT
    `Location`,
    COUNT(*) AS total_records,
    SUM(CASE WHEN `Inspection results` = 'Fail'
        THEN 1 ELSE 0 END) AS failed_records,
    ROUND(
        SUM(CASE WHEN `Inspection results` = 'Fail'
            THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS failure_percentage,
    ROUND(AVG(`Defect rates`), 2) AS avg_defect_rate
FROM supply_chain_data
GROUP BY `Location`
ORDER BY failure_percentage DESC;

WITH category_revenue AS (
    SELECT
        `Location`,
        `Product type`,
        ROUND(SUM(`Revenue generated`), 2) AS total_revenue
    FROM supply_chain_data
    GROUP BY `Location`, `Product type`
),
ranked_categories AS (
    SELECT
        `Location`,
        `Product type`,
        total_revenue,
        RANK() OVER (
            PARTITION BY `Location`
            ORDER BY total_revenue DESC
        ) AS revenue_rank
    FROM category_revenue
)
SELECT
    `Location`,
    `Product type`,
    total_revenue,
    revenue_rank
FROM ranked_categories
WHERE revenue_rank = 1
ORDER BY total_revenue DESC;

WITH category_revenue AS (
    SELECT
        `Location`,
        `Product type`,
        ROUND(SUM(`Revenue generated`), 2) AS total_revenue
    FROM supply_chain_data
    GROUP BY
        `Location`,
        `Product type`
),
ranked_categories AS (
    SELECT
        `Location`,
        `Product type`,
        total_revenue,
        RANK() OVER (
            PARTITION BY `Location`
            ORDER BY total_revenue ASC
        ) AS revenue_rank
    FROM category_revenue
)
SELECT
    `Location`,
    `Product type`,
    total_revenue,
    revenue_rank
FROM ranked_categories
WHERE revenue_rank = 1
ORDER BY total_revenue ASC;

SELECT
    COUNT(*) AS total_records,
    SUM(SKU IS NULL) AS null_sku,
    SUM(`Product type` IS NULL) AS null_category,
    SUM(`Revenue generated` IS NULL) AS null_revenue,
    SUM(`Supplier name` IS NULL) AS null_supplier,
    COUNT(DISTINCT SKU) AS unique_skus
FROM supply_chain_data;


SELECT COUNT(*) AS duplicate_groups
FROM (
    SELECT
        `Product type`,
        SKU,
        Price,
        Availability,
        `Number of products sold`,
        `Revenue generated`,
        `Customer demographics`,
        `Stock levels`,
        `Lead times`,
        `Order quantities`,
        `Shipping times`,
        Carrier,
        `Shipping costs`,
        `Supplier name`,
        Location,
        `Manufacturing lead time`,
        `Production volumes`,
        `Manufacturing costs`,
        `Inspection results`,
        `Defect rates`,
        `Transportation modes`,
        Routes
    FROM supply_chain_data
    GROUP BY
        `Product type`, SKU, Price, Availability,
        `Number of products sold`, `Revenue generated`,
        `Customer demographics`, `Stock levels`,
        `Lead times`, `Order quantities`, `Shipping times`,
        Carrier, `Shipping costs`, `Supplier name`, Location,
        `Manufacturing lead time`, `Production volumes`,
        `Manufacturing costs`, `Inspection results`,
        `Defect rates`, `Transportation modes`, Routes
    HAVING COUNT(*) > 1
) AS d;



SELECT
    COUNT(*) AS total_records,
    SUM(
        ROUND(Price * `Number of products sold`, 2)
        <> ROUND(`Revenue generated`, 2)
    ) AS mismatch_records,
    ROUND(
        AVG(ABS(
            Price * `Number of products sold`
            - `Revenue generated`
        )), 2
    ) AS avg_absolute_difference
FROM supply_chain_data;

SELECT
    `Product type`,
    COUNT(*) AS products,
    SUM(`Number of products sold`) AS units_sold,
    ROUND(SUM(`Revenue generated`), 2) AS revenue,
    ROUND(AVG(`Stock levels`), 2) AS avg_stock,
    ROUND(AVG(`Defect rates`), 2) AS avg_defect,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_days
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY revenue DESC;

SELECT
    `Supplier name`,
    COUNT(*) AS products,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(AVG(`Defect rates`), 2) AS avg_defect,
    SUM(`Inspection results` = 'Pass') AS passed,
    SUM(`Inspection results` = 'Fail') AS failed,
    SUM(`Inspection results` = 'Pending') AS pending,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_days
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY total_revenue DESC;

SELECT
    COUNT(*) AS total_skus,
    COUNT(DISTINCT SKU) AS unique_skus,
    COUNT(*) - COUNT(DISTINCT SKU) AS duplicate_sku_count
FROM supply_chain_data;















