-- Create Product Table

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    stock_quantity INT,
    reorder_level INT,
    status VARCHAR(20)
);

-- Insert Product Details

INSERT INTO products VALUES
(1, 'Soap', 5, 20, 'Active'),
(2, 'Shampoo', 30, 10, 'Active'),
(3, 'Toothpaste', 3, 15, 'Active'),
(4, 'Brush', 8, 10, 'Inactive'),
(5, 'Face Wash', 4, 12, 'Active');

-- Display Active Products Below Reorder Level

SELECT *
FROM products
WHERE status = 'Active'
AND stock_quantity < reorder_level
ORDER BY stock_quantity ASC;
