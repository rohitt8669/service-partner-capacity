-- Sample data. Assumes one partner can do 15 jobs a week.

-- Step 1: clean the imported table
CREATE TABLE capacity AS
SELECT c1 AS service, CAST(c2 AS INTEGER) AS week,
       CAST(c3 AS INTEGER) AS requests, CAST(c4 AS INTEGER) AS completed,
       CAST(c5 AS INTEGER) AS partners
FROM ServiceCapacityData
WHERE c1 <> 'service';

-- Step 2: find which services need more partners
SELECT service,
       ROUND(100.0 * SUM(completed) / SUM(requests), 1) AS completion_rate,
       ROUND(1.0 * SUM(requests) / SUM(partners), 1) AS requests_per_partner,
       ROUND(AVG(requests) / 15.0 - AVG(partners), 1) AS extra_partners_needed
FROM capacity
GROUP BY service
ORDER BY extra_partners_needed DESC;
