Query shows all of the customers from Kyiv, who have spent more money than the average buyer did.
CTE (WITH higher_orders..) takes all of the orders which were made in Kyiv,
it is later joined together with all of the other 4 tables (JOIN customers...).
Subquery (SELECT(MIN)...) takes a date of the first order the customer has made,
followed by calculations of the average value itself and sum of purchased units.
GROUP BY groups customers, HAVING chooses total amount spent which is higher
compared to the average amount (per customer) spent in Kyiv.
ORDER BY and LIMIT sorts the final view of the query - can be modified to see
the top spenders, or many higher-than-the-average buyers.
