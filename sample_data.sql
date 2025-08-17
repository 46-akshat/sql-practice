INSERT INTO Customers (name, email) VALUES
('Akshat Jain', 'akshat@example.com'),
('Rohit Sharma', 'rohit@example.com'),
('Neha Gupta', 'neha@example.com');

INSERT INTO Restaurants (name, location) VALUES
('SpiceHub', 'Kolkata'),
('Foodies Point', 'Ghaziabad');

INSERT INTO Orders (customer_id, restaurant_id) VALUES
(1, 1),
(2, 2),
(3, 1);

INSERT INTO Order_Items (order_id, item_name, quantity, price) VALUES
(1, 'Paneer Butter Masala', 2, 250.00),
(1, 'Naan', 4, 40.00),
(2, 'Burger', 1, 150.00),
(3, 'Pasta', 2, 200.00);
