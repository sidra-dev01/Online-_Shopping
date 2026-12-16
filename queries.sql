1. Products Foreign Key

ALTER TABLE products
ADD CONSTRAINT fk_product_category
FOREIGN KEY (category_id)
REFERENCES categories(category_id);



2.Orders Foreign Key

alter table orders 
add constraint fk_orders_customers
foreign key (cid)
REFERENCES  customers (cid);

3.orderdetails Foreign Key

alter table orderdetails
add CONSTRAINT fk_orderdetails_orders
foreign key (oid)
REFERENCES orders(oid);

4.orderedetails foreign key


ALTER TABLE orderdetails
ADD CONSTRAINT fk_orderdetails_products
FOREIGN KEY (pid)
REFERENCES products(pid);

5.All Product Display
SELECT * FROM products;

6.Specific Coulmn display
SELECT pname, price FROM products;

7.where condition
SELECT * FROM products
WHERE price > 1500;

8.AND Condition
SELECT * FROM products
WHERE price > 1000 AND stockquantity > 10;

9.OR Condition
SELECT * FROM products
WHERE category_id = 1 OR category_id = 2;

10.Order By(asc)

SELECT * FROM products
ORDER BY price ASC;

11.DESC
SELECT * from products order by stockquantity DESC;

12.Distinct
SELECT DISTINCT category_id
FROM products;

13.Limit
SELECT * FROM products
LIMIT 3;

14.Like
select *from products where pname like b%;

15.Between
SELECT * FROM products
WHERE price BETWEEN 1000 AND 10000;

`16.In
SELECT * FROM products
WHERE category_id IN (1, 2, 3);

17.update 

update products set price=1300 where pid=104;

18.SUM 
SELECT SUM(stockquantity)
FROM products;

19.AVG

SELECT AVG(price)
FROM products;

20.MIN
SELECT MIN(price)
FROM products;

21.MAX

SELECT MAX(price)
FROM products;

22.COUNT
SELECT COUNT(*) FROM products;

23.GROUP BY

SELECT category_id, COUNT(*) AS total_products
FROM products
GROUP BY category_id;

24.HAVING

SELECT category_id, COUNT(*) AS total_products
FROM products
GROUP BY category_id
HAVING COUNT(*) > 1;
