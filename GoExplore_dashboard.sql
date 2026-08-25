-- GoExplore CEO Dashboard — source query for Looker Studio
 
SELECT
    r.`Retailer name` AS retailer_name,
    r.`Type` AS retailer_type,
    CASE
        WHEN r.Type IN ('Golf Shop', 'Eyewear Store') THEN 'Specialty'
        WHEN r.Type IN ('Sports Store', 'Outdoors Shop', 'Department Store') THEN 'General'
        ELSE 'Other'
    END AS retailer_category,
    r.`Country` AS country,

 CASE
        WHEN r.Country IN (
            'France', 'Switzerland', 'Germany', 'Sweden',
            'Netherlands', 'Italy', 'Spain', 'Denmark',
            'Finland', 'United Kingdom', 'Belgium', 'Austria'
        ) THEN 'Europe'

        WHEN r.Country IN (
            'Canada', 'United States', 'Mexico'
        ) THEN 'North America'

        WHEN r.Country IN (
            'Japan', 'Korea', 'Singapore', 'China'
        ) THEN 'East Asia'

        WHEN r.Country = 'Australia'
            THEN 'South Pacific'

        WHEN r.Country = 'Brazil'
            THEN 'South America'

        ELSE 'UNSPECIFIED'
    END AS region,

    p.`Product line` AS product_line,
    p.`Product type` AS product_type,
    p.`Product` AS product,
    p.`Product brand` AS product_brand,
    p.`Product color` AS product_color,

    p.`Unit cost` AS unit_cost,
    p.`Unit price` AS unit_suggested_price,

    m.`Order method type` AS order_method_type,

    ds.`Date` AS order_date,
    ds.Quantity AS quantity,
    ds.Unit_price AS unit_full_price,
    ds.Unit_sale_price AS unit_sale_price,

    -- Derived metrics
    ROUND(ds.Quantity * ds.Unit_sale_price, 2) AS order_value,
    ROUND(ds.Quantity * p.`Unit cost`, 2) AS total_cost,
    ROUND((ds.Quantity * ds.Unit_sale_price) - (ds.Quantity * p.`Unit cost`), 2) AS profit,
    SAFE_DIVIDE(
        (ds.Quantity * ds.Unit_sale_price) - (ds.Quantity * p.`Unit cost`),
        (ds.Quantity * ds.Unit_sale_price)
    ) AS profit_margin

FROM `goexplore1-505408.ge1.retailers` AS r

INNER JOIN `goexplore1-505408.ge1.dailysales` AS ds
    ON ds.Retailer_code = r.`Retailer code`

LEFT JOIN `goexplore1-505408.ge1.products` AS p
    ON ds.Product_number = p.`Product number`