--Assignment

--Filter information regarding individuals who were contacted via the organic or adwords channel 
--and started their accounts in 2016, sorted from newest to oldest

 
SELECT * 
FROM web_events
WHERE channel IN ('organic', 'adwords')
AND occurred_at BETWEEN '2016-01-01 00:00:00' AND '2016-12-31 23:59:59'
ORDER BY occurred_at DESC;

--Filter all the company whose names do not start with 'C' and end with 'S'

SELECT *
FROM accounts
WHERE name NOT LIKE 'C%S';

-- Filter list of orders where standard_qty is zero either the gloss_qty or poster_qty is over 1000

SELECT *
FROM orders
WHERE standard_qty = 0
AND (gloss_qty > 1000 OR poster_qty > 1000);


--Retrieve all the accounts whose primary point of contact has a name that starts with 'T' or 'E' 
--results should be ordered alphabetically
SELECT *
FROM accounts
WHERE primary_poc LIKE 'T%'
OR primary_poc LIKE 'E%'
ORDER BY primary_poc ASC;


--Retrieve the total number of unique sales reps and unique accounts

SELECT
     name,sales_rep_id 
FROM accounts;



SELECT 
    COUNT(DISTINCT name) AS total_unique_accounts,
    COUNT(DISTINCT sales_rep_id) AS total_unique_sales_reps
FROM accounts;




--Retrieve the website and primary point of contact for these accounts;
--Walmart, Target, and Nordstrom

SELECT name, website, primary_poc
FROM accounts
WHERE name IN ('Walmart','Target', 'Nordstrom');