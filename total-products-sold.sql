-- Query: Q_Total_Products_Sold
-- SQL dialect: Microsoft Access (ACE/Jet SQL)
-- Purpose: Summarize ordered quantities by product across all variants.
-- Note: Includes all matching order items; does not exclude cancelled orders
-- or subtract returned quantities.

SELECT
    PRODUCT.PRODUCT_ID,
    PRODUCT.PRODUCT_NAME,
    SUM(ORDER_ITEM.QUANTITY) AS TOTAL_QUANTITY_SOLD
FROM
    (
        PRODUCT
        INNER JOIN PRODUCT_VARIANT ON PRODUCT.PRODUCT_ID = PRODUCT_VARIANT.PRODUCT_ID
    )
    INNER JOIN ORDER_ITEM ON PRODUCT_VARIANT.VARIANT_ID = ORDER_ITEM.VARIANT_ID
GROUP BY
    PRODUCT.PRODUCT_ID,
    PRODUCT.PRODUCT_NAME
ORDER BY
    SUM(ORDER_ITEM.QUANTITY) DESC;
