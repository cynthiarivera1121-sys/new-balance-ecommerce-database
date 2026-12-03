-- Project: New Balance E-Commerce Database (academic case study)
-- Original Access query: Q_Refunds_By_Order
-- Purpose: Count refund records and sum refund amounts by order.
-- Dialect: Microsoft Access SQL.
-- Note: Includes only orders with matching refund records;
-- refund status is not filtered.

SELECT
    ORDER_RETURN.ORDER_ID,
    COUNT(REFUND.REFUND_ID) AS NUMBER_OF_REFUNDS,
    SUM(REFUND.REFUND_AMOUNT) AS TOTAL_REFUNDED
FROM
    ORDER_RETURN
    INNER JOIN REFUND ON ORDER_RETURN.RETURN_ID = REFUND.RETURN_ID
GROUP BY
    ORDER_RETURN.ORDER_ID
ORDER BY
    SUM(REFUND.REFUND_AMOUNT) DESC;
