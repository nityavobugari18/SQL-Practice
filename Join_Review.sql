SELECT c.customer_name, o.order_id, o.amount
FROM ORDERS o
INNER JOIN Customers c
ON o.customer_id = c.customer_id;

SELECT c.customer_name, o.order_id, o.amount
FROM ORDERS o
RIGHT JOIN Customers c
ON o.customer_id = c.customer_id;

SELECT c.customer_name
FROM Orders o
RIGHT JOIN Customers c 
ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

SELECT o.order_id, c.customer_name, o.amount
FROM Customers c
RIGHT JOIN Orders o 
ON o.customer_id = c.customer_id;

SELECT c.customer_name, o.order_id, o.amount
FROM Customers c
INNER JOIN Orders o
ON o.customer_id = c.customer_id
WHERE o.amount > 6000;

SELECT c.customer_name, SUM(o.amount) as total_order_amount
FROM Orders o 
RIGHT JOIN Customers c 
ON o.customer_id = c.customer_id 
GROUP BY c.customer_id;

SELECT c.customer_name, COUNT(o.order_id) as number_of_orders
FROM Orders o 
RIGHT JOIN Customers c
ON o.customer_id = c.customer_id
GROUP BY c.customer_id;


