SELECT * FROM products;

SELECT name FROM categories;

SELECT * FROM products ORDER BY price DESC LIMIT 1;

SELECT * FROM products ORDER BY price ASC LIMIT 1;

SELECT * FROM products WHERE price > 50000;

SELECT * FROM sales ORDER BY sale_date LIMIT 10;

SELECT * FROM sales WHERE quantity > 3;

SELECT * FROM sales WHERE total_amount > 100000;

SELECT * FROM products WHERE name LIKE '%Книга%';

SELECT * FROM sales WHERE sale_date::date = '2023-05-15';

SELECT COUNT(*) FROM categories;


SELECT COUNT(*) FROM products;

SELECT AVG(price) FROM products;

SELECT SUM(total_amount) FROM sales;

SELECT MAX(total_amount) FROM sales;

SELECT MIN(total_amount) FROM sales;

SELECT SUM(quantity) FROM sales;

SELECT product_id, SUM(quantity) FROM sales GROUP BY product_id;

SELECT product_id, SUM(total_amount) FROM sales GROUP BY product_id;

SELECT product_id, SUM(total_amount) 
FROM sales 
GROUP BY product_id 
HAVING SUM(total_amount) > 1000000;

SELECT sale_date::date, COUNT(*) FROM sales GROUP BY sale_date::date;

SELECT sale_date::date, SUM(total_amount) 
FROM sales 
GROUP BY sale_date::date 
ORDER BY SUM(total_amount) DESC 
LIMIT 1;

SELECT p.name, c.name FROM products p JOIN categories c ON p.category_id = c.category_id;

SELECT s.*, p.name FROM sales s JOIN products p ON s.product_id = p.product_id;

SELECT c.name, SUM(s.total_amount) 
FROM sales s 
JOIN products p ON s.product_id = p.product_id 
JOIN categories c ON p.category_id = c.category_id 
GROUP BY c.name;

SELECT c.name 
FROM categories c 
JOIN products p ON c.category_id = p.category_id 
JOIN sales s ON p.product_id = s.product_id 
GROUP BY c.name 
ORDER BY AVG(s.total_amount) DESC 
LIMIT 1;

SELECT s.sale_date, p.name as product, c.name as category, s.total_amount 
FROM sales s
JOIN products p ON s.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id;

SELECT p.name FROM products p LEFT JOIN sales s ON p.product_id = s.product_id WHERE s.sale_id IS NULL;

SELECT * FROM products WHERE price > (SELECT AVG(price) FROM products);

SELECT p.name, c.name as category, SUM(s.total_amount) as revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
GROUP BY p.name, c.name
ORDER BY revenue DESC
LIMIT 3;