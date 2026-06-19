-- Remove missing customers
DELETE FROM sales
WHERE customer_id IS NULL;


-- Remove cancelled orders
DELETE FROM sales
WHERE invoice_no LIKE 'C%';


-- Remove invalid quantity
DELETE FROM sales
WHERE quantity <=0;


-- Remove invalid price
DELETE FROM sales
WHERE unit_price <=0;


-- Create revenue column
ALTER TABLE sales
ADD COLUMN revenue NUMERIC(12,2);


UPDATE sales
SET revenue = quantity * unit_price;