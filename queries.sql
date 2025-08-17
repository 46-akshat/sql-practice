-- 1. Fetch all orders with customer details
SELECT o.order_id, c.name AS customer, r.name AS restaurant, o.order_date
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Restaurants r ON o.restaurant_id = r.restaurant_id;

-- 2. Get top 3 most ordered food items
SELECT item_name, SUM(quantity) AS total_sold
FROM Order_Items
GROUP BY item_name
ORDER BY total_sold DESC
LIMIT 3;

-- 3. Retrieve total sales grouped by restaurant
SELECT r.name AS restaurant, SUM(oi.quantity * oi.price) AS total_sales
FROM Orders o
JOIN Restaurants r ON o.restaurant_id = r.restaurant_id
JOIN Order_Items oi ON o.order_id = oi.order_id
GROUP BY r.name;

-- 4. Find customers who never placed an order
SELECT c.name, c.email
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
