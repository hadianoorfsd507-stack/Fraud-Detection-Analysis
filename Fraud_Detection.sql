SELECT * FROM FRAUD_DETECTION;

--Merchant Category

SELECT 
    merchant_category, 
    SUM(amount) AS total_fraud_amount,
    COUNT(*) AS fraud_count
FROM FRAUD_DETECTION
WHERE fraud_label = 1
GROUP BY merchant_category
ORDER BY total_fraud_amount DESC;


--Fraud Incidents Device Type

SELECT 
    device_type, 
    COUNT(*) AS fraud_incidents,
    ROUND(AVG(amount), 2) AS avg_fraud_value
FROM FRAUD_DETECTION
WHERE fraud_label = 1
GROUP BY device_type
ORDER BY fraud_incidents DESC;

--Fraud Country
SELECT 
    country, 
    COUNT(CASE WHEN fraud_label = 1 THEN 1 END) AS fraud_cases,
    COUNT(*) AS total_transactions,
    ROUND((COUNT(CASE WHEN fraud_label = 1 THEN 1 END) / COUNT(*)) * 100, 2) AS fraud_percentage
FROM FRAUD_DETECTION
GROUP BY country
ORDER BY fraud_percentage DESC;

