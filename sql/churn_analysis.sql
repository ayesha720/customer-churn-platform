SELECT *
FROM customer_churn_cleaned
LIMIT 10;

SELECT COUNT(*) AS total_customers
FROM customer_churn_cleaned;

SELECT `Churn Value`, COUNT(*) AS total_customers
FROM customer_churn_cleaned
GROUP BY `Churn Value`;

SELECT ROUND(AVG(`Churn Value`) * 100, 2) AS churn_rate
FROM customer_churn_cleaned;

SELECT Contract,COUNT(*) AS total_customers, SUM(`Churn Value`) AS churned_customers
FROM customer_churn_cleaned
GROUP BY Contract;

SELECT Contract,COUNT(*) AS total_customers,
SUM(`Churn Value`) AS churned_customers,
ROUND(SUM(`Churn Value`) / COUNT(*) * 100,2) AS churn_rate
FROM customer_churn_cleaned
GROUP BY Contract
ORDER BY churn_rate DESC;

SELECT `Payment Method`,
COUNT(*) AS total_customers,
SUM(`Churn Value`) AS churned_customers,
ROUND(SUM(`Churn Value`) / COUNT(*) * 100,2) AS churn_rate
FROM customer_churn_cleaned
GROUP BY `Payment Method`
ORDER BY churn_rate DESC;

SELECT `Internet Service`,
COUNT(*) AS total_customers,
SUM(`Churn Value`) AS churned_customers,
ROUND(SUM(`Churn Value`) / COUNT(*) * 100,2) AS churn_rate
FROM customer_churn_cleaned
GROUP BY `Internet Service`
ORDER BY churn_rate DESC;

SELECT `Churn Value`,
ROUND(AVG(`Tenure Months`), 2) AS avg_tenure_months
FROM customer_churn_cleaned
GROUP BY `Churn Value`;

SELECT `Churn Value`,
ROUND(AVG(`Monthly Charges`), 2) AS avg_monthly_charges
FROM customer_churn_cleaned
GROUP BY `Churn Value`;

SELECT `Tech Support`,
COUNT(*) AS total_customers,
SUM(`Churn Value`) AS churned_customers,
ROUND(SUM(`Churn Value`) / COUNT(*) * 100,2) AS churn_rate
FROM customer_churn_cleaned
GROUP BY `Tech Support`
ORDER BY churn_rate DESC;