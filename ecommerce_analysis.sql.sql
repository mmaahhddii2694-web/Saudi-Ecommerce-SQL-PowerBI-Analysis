/* ============================================================
تحليل المتجر الإلكتروني | المبيعات والعملاء والمخزون
Author: Mahdi Alhajji
Database: Supabase (PostgreSQL)
============================================================ */



/* ============================================================
الملخص التنفيذي
============================================================

• الإيراد من الطلبات المكتملة: 196166.35 خلال 10 أشهر من يناير إلى أكتوبر.
• نسبة الإلغاء العامة: 14.2 في المئة، أي 71 طلبا من أصل 500. أعلاها في المدينة المنورة
  بنسبة 24.4 في المئة، ثم الطائف وأبها والأحساء بنسبة 20 في المئة أو أكثر.
• كبار العملاء: 34 عميلا يولدون 58.1 في المئة من الإيراد.
• المخزون: 8 منتجات مخزونها أقل من 30 وحدة، منها 7 منتجات انباع من كل منها أكثر من 10 وحدات.
• الرياض: المدينة الأولى في الفئات الست، وتشكل 26.0 في المئة من الإيراد.

أهم الإجراءات: إعادة طلب المنتجات السبعة، وحماية كبار العملاء،
ومراجعة الإلغاءات في المدينة المنورة أولا.

Executive Summary

• Revenue from completed orders: 196166.35 over 10 months (January to October).
• Overall cancellation rate: 14.2% (71 of 500 orders). Highest in Madinah at 24.4%, followed by
  Taif, Abha and Al Ahsa at 20% or higher.
• VIP customers: 34 customers generate 58.1% of revenue.
• Inventory: 8 products have stock below 30 units, 7 of them sold more than 10 units each.
• Riyadh: top city in all six categories, with 26.0% of revenue.

Key actions: restock the 7 products, protect VIP customers, and review cancellations in
Madinah first.
============================================================ */




/* ============================================================
القسم 1 | تعريف المتجر
============================================================ */


/*
Task 1
 ثلاثة أسطر تعرّف فيها المتجر: وش يبيع، وفي أي مدن، ووش يحتوي كل جدول
1. What does the store sell? 
   An online retail store offering products across six categories:
   Sports, Electronics, Accessories, Home, Books, and Fashion.

2. Which cities does it operate in? 
   It serves customers across 12 Saudi cities:
   Riyadh, Jeddah, Makkah, Madinah, Dammam, Al Khobar, Al Ahsa, Jubail, Taif, Abha, Tabuk, and Hail.

3. What does each table contain? 
   The database consists of five tables: 
   products (product details, pricing, and stock), customers (customer profiles and cities),
   orders (order dates and statuses), order_items (individual items and quantities per order),
   and raw_signups (initial user registration logs and acquisition sources).
*/




/*
Task 2
يعرض اسم كل منتج وفئته وسعره بعد إضافة ضريبة القيمة المضافة 15% في عمود باسم السعر مع الضريبة.
Returns each product's name, category, and price including 15% VAT in a column named price_with_vat.
*/

select product_name,category,
       ROUND(price*1.15,2) as price_with_vat
from products;       

/*
التفسير

• النتيجة : (الأسعار مع الضريبة): يعرض الاستعلام 48 منتجا بسعر كل منتج شاملا الضريبة 15 في المئة.
• Result : (Prices with VAT): The query returns 48 products, each with its price including 15% VAT


• SELECT: Specifies the columns you want to display in the final output:
• product_name: Displays the name of the product.
• category: Displays the category the product belongs to.
• ROUND(price * 1.15, 2): Multiplies the original price by 1.15 to add 15% VAT, then uses the ROUND
  function to round the result to 2 decimal places (e.g., 115.50).
• AS price_with_vat: Assigns an alias (a readable column header) to the calculated column so it
  appears as price_with_vat instead of showing the raw formula.
• FROM products: Specifies the table from which to pull the data, which is the products table.
*/



/*
Task 3
يعرض فئات المنتجات بدون تكرار.
Returns the distinct product categories, with no duplicates.
*/

select distinct category 
from products;

/*
التفسير

• النتيجة : (فئات المنتجات): يبيع المتجر 6 فئات مختلفة: الرياضة، الإلكترونيات، الإكسسوارات، المنزل،
  الكتب، والأزياء.
• Result : (Product Categories): The store has 6 distinct categories: Sports, Electronics,
  Accessories, Home, Books, and Fashion.


• SELECT DISTINCT: Instructs the database to return only unique (non-duplicate) values. If a
  category appears 50 times in your table, it will only show up once in the results.
• category: Specifies the column you want to check for unique values.
• FROM products: Specifies the table from which to pull the data (products).
*/




/*
Task 4
يعرض حالات الطلبات بدون تكرار.
Returns the distinct order statuses, with no duplicates.
*/

select distinct status 
from orders;

/*
التفسير

• النتيجة : (حالات الطلبات): توجد 4 حالات للطلبات (مكتمل - قيد الانتظار - ملغي - مرتجع)
• Result : (Order Statuses): There are 4 distinct order statuses: completed, cancelled, pending, and
  returned.

• SELECT DISTINCT: Ensures the database returns only unique values, filtering out any repeated
  statuses.
• status: Specifies the column you are checking (which tracks the current state of each order).
• FROM orders: Specifies the table from which to pull the data (orders).
*/







/* ============================================================
  القسم 2 | قوائم الحملات
============================================================ */

/*
Task 1
عرض قائمة حملة الإيميل: عملاء الرياض وجدة الذين لديهم إيميل صالح، مرتبين حسب المدينة ثم الاسم.
Email campaign list: customers in Riyadh and Jeddah with a valid email, ordered by city then name.
*/

select customer_name, city, email
from customers
where city in ('Riyadh', 'Jeddah')
  and email is not null
  and trim(email) <> ''
order by city, customer_name;

/*
التفسير

• النتيجة : (قائمة حملة الإيميل): 55 من أصل 60 عميلا في الرياض وجدة لديهم إيميل صالح، أي أن 5 عملاء
  فقط تم استبعادهم.
• Result : (Email Campaign List): 55 of the 60 customers in Riyadh and Jeddah have a valid email, so
  only 5 customers are excluded.

	• Who benefits? The Marketing Team, to send targeted email promotions and campaigns to customers in
	  Riyadh and Jeddah.


• SELECT customer_name, city, email: Specifies the three columns to display in the final output
  (customer name, city, and email).
• FROM customers: Identifies the table from which to pull the data.
• WHERE city IN ('Riyadh', 'Jeddah'): Filters the results to customers from Riyadh or Jeddah only.
  IN is a cleaner shorthand for multiple OR conditions.
• AND email IS NOT NULL: Excludes customers whose email field is NULL (missing).
• AND TRIM(email) <> '': Excludes customers whose email is empty or contains only spaces, so the
  campaign only targets valid addresses.
• ORDER BY city, customer_name: Sorts the output by city first (Jeddah appears before Riyadh), then
  by customer name within each city. Ascending order is the default, so ASC is not needed.


*/



/*
Task 2
يعرض المنتجات التي يقل مخزونها عن 30 وحدة، مرتبة من الأقل مخزونا إلى الأكثر.
Returns the products with stock below 30 units, ordered from lowest stock to highest.
*/

select * 
from products 
where stock_quantity < 30
order by stock_quantity asc;

/*
التفسير

• النتيجة : (المخزون المنخفض): يوجد 8 منتجات مخزونها أقل من 30 وحدة.
• Result : (Low Stock): 8 products have stock below 30 units.

	• Who benefits? The Inventory & Procurement Team, to restock items early before they run out.

• SELECT *: Retrieves all columns from the table (such as product ID, name, category, price, and
  stock quantity) so you have full details for restocking decisions.
• FROM products: Specifies the table from which to pull the data, which is the products table.
• WHERE stock_quantity < 30: Filters the results to include only products whose current stock is
  strictly less than 30.
• ORDER BY stock_quantity ASC: Sorts the results in ascending order (ASC) based on stock quantity,
  placing the most critically low items at the very top of the list.
*/




/*
Task 3
يعرض أغلى 5 منتجات في فئة الإلكترونيات، مرتبة من الأعلى سعرا إلى الأقل.
Returns the 5 most expensive products in the Electronics category, from highest price to lowest.
*/
select * from products 
where category = 'Electronics'
order by price desc limit 5;
 
/*
التفسير

• النتيجة : (أغلى 5 منتجات إلكترونيات): هاتف ذكي ألفا بسعر 1299.00 ومخزونه 131، ثم جهاز لوحي إير
  بسعر 1099.00 ومخزونه 120، ثم هاتف ذكي ميني بسعر 749.00 ومخزونه 138، ثم ساعة ذكية فيت بسعر 399.00
  ومخزونها 28، ثم قرص تخزين محمول بسعر 349.00 ومخزونه 55.
• Result : (Top 5 Most Expensive Electronics): Smartphone Alpha at 1299.00 (131 in stock), then
  Tablet Air at 1099.00 (120), Smartphone Mini at 749.00 (138), Smartwatch Fit at 399.00 (28), and
  Portable SSD at 349.00 (55).


	• Who benefits? The Sales & Product Management Team, to highlight high-value items in promotions
	  and monitor competitive pricing.


• SELECT *: Retrieves all columns from the table (such as product ID, name, category, price, and
  stock quantity).
• FROM products: Specifies the products table as the source of the data.
• WHERE category = 'Electronics': Filters the records to include only products belonging to the
  Electronics category.
• ORDER BY price DESC: Sorts the filtered products by price in descending order (DESC), placing the
  most expensive items at the top.
• LIMIT 5: Restricts the output to only the first 5 rows, returning the top 5 highest-priced
  products
*/







/* ============================================================
  القسم 3 | المؤشرات وجودة البيانات
============================================================ */

/*
Task 1
يعرض لكل حالة طلب عدد الطلبات وعدد العملاء المختلفين الذين لديهم طلبات
في هذه الحالة.
Returns, for each order status, the number of orders and the number of distinct customers
with orders in that status.
*/

select status,
       count(order_id) as count_order,
       count(distinct customer_id) as count_customer 
from orders
group by status;

/*
التفسير

• النتيجة : (توزيع الطلبات حسب الحالة): المكتملة 347 طلبا من 123 عميلا، الملغاة 71 طلبا من 57 عميلا،
  المعلقة 56 طلبا من 49 عميلا، المرتجعة 26 طلبا من 23 عميلا، من إجمالي 500 طلب. مجموع العملاء في
  الحالات (252) أكبر من 150 لأن العميل الواحد قد يكون له طلبات في أكثر من حالة.
• Result : (Order Status Breakdown): Completed 347 orders from 123 customers, cancelled 71 from 57,
  pending 56 from 49, returned 26 from 23, out of 500 orders in total. The customer counts add up to
  252, more than the 150 customers, because one customer can have orders in several statuses.


• SELECT status: Displays the order status (completed, returned, pending, cancelled) for each group.
• COUNT(order_id) AS count_order: Counts the total number of orders belonging to each status.
• COUNT(DISTINCT customer_id) AS count_customer: Counts the number of unique customers per status,
  ensuring a customer who placed multiple orders is only counted once.
• FROM orders: Specifies the orders table as the data source.
• GROUP BY status: Groups the records by order status so the aggregate functions (COUNT) calculate
  totals separately for each status.
*/



/*
Task 2
يعرض عدد العملاء في كل مدينة، مرتبا من المدينة الأكثر عملاء إلى الأقل.
Returns the number of customers in each city, ordered from the city with the most
customers to the fewest.
*/

select city,
       count(customer_id)as customer_count
from customers
group by city
order by customer_count desc;

/*
التفسير

• النتيجة : (العملاء حسب المدينة): الرياض 34، جدة 26، الدمام 14، المدينة المنورة 12، مكة المكرمة 12،
  الخبر 10، الأحساء 8، أبها 7، حائل 7، تبوك 7، الطائف 7، الجبيل 6، بإجمالي 150 عميلا.
• Result : (Customers by City): Riyadh 34, Jeddah 26, Dammam 14, Madinah 12, Makkah 12, Al Khobar
  10, Al Ahsa 8, Abha 7, Hail 7, Tabuk 7, Taif 7, Jubail 6, for a total of 150 customers.



• SELECT city, COUNT(customer_id) AS customer_count: Displays each city name alongside the total
  count of customers registered in that city.
• FROM customers: Specifies the customers table as the data source.
• GROUP BY city: Groups the customer records by city so the COUNT function calculates a separate
  total for each city.
• ORDER BY customer_count DESC: Sorts the results in descending order (DESC), placing the cities
  with the largest customer base at the top.
*/



/*
Task 3
من جدول التسجيلات الخام، عرض عدد الإيميلات الفريدة في كل مدينة بعد التنظيف،
والمدينة الفارغة تظهر باسم غير معروفة.
From the raw signups table, shows the number of unique emails per city after cleaning,
with empty cities shown as 'Unknown'.
*/

SELECT COALESCE(NULLIF(INITCAP(TRIM(city)), ''), 'Unknown') AS clean_city,
       COUNT(DISTINCT NULLIF(LOWER(TRIM(email)), '')) AS unique_email
FROM raw_signups
GROUP BY clean_city;


/*
التفسير


• النتيجة : (التسجيلات بعد التنظيف حسب المدينة): الرياض 5 إيميلات فريدة، الخبر 3، جدة 3، أبها 2،
  مكة المكرمة 2، تبوك 2، غير معروفة 2، الدمام 1، المدينة المنورة 1، الطائف 1، بإجمالي 22 إيميلا فريدا.

• Result : (Cleaned Signups by City): Riyadh 5 unique emails, Al Khobar 3, Jeddah 3, Abha 2, Makkah
  2, Tabuk 2, Unknown 2, Dammam 1, Madinah 1, Taif 1, for a total of 22 unique emails.

• TRIM(city): Removes leading and trailing spaces from the city value.
• INITCAP(...): Standardizes the capitalization so "riyadh", "RIYADH" and "Riyadh" all become
  "Riyadh" and are grouped together.
• NULLIF(..., ''): Turns an empty city (after trimming) into NULL.
• COALESCE(..., 'Unknown') AS clean_city: Replaces NULL with 'Unknown', so signups with no city
  still appear as their own group.
• LOWER(TRIM(email)): Cleans the email by removing spaces and lowercasing it, so "Ali@x.com " and
  "ali@x.com" count as the same email.
• NULLIF(LOWER(TRIM(email)), ''): Turns empty emails into NULL, because COUNT(DISTINCT ...) ignores
  NULL and empty emails are not counted.
• COUNT(DISTINCT ...) AS unique_email: Counts each unique cleaned email once per city.
• FROM raw_signups: The raw, uncleaned signups table.
• GROUP BY clean_city: Groups the results by the cleaned city name.

*/





/* Task 4
أكثر مشكلة لاحظتها في بيانات التسجيلات


• أبرز مشكلة في بيانات التسجيلات الخام: من أصل 30 تسجيلا، 2 بدون مدينة و4 بدون إيميل، وبين الإيميلات
  المعبّأة (26) يوجد 4 تسجيلات مكررة (22 إيميلا فريدا).
• Most noticeable issue in raw_signups: Of 30 signups, 2 have no city and 4 have no email, and the
  26 non-empty emails contain 4 duplicate rows (22 unique emails).


*/





/* ============================================================
  القسم 4 | المبيعات والمخزون
============================================================ */

/*
Task 1
يعرض إيراد كل شهر من الطلبات المكتملة فقط، مرتبا من الشهر الأعلى إيرادا إلى الأقل.
Returns the revenue for each month from completed orders only, ordered from the highest-earning
month to the lowest.
*/   

select date_trunc('month',o.order_date)::date as month,
       sum(oi.quantity*oi.unit_price)as revenue
from orders o join order_items oi on o.order_id=oi.order_id
where o.status='completed'
group by month
order by revenue desc;

/*
التفسير


• النتيجة : (الإيراد الشهري من الطلبات المكتملة): أكتوبر 26772.25، سبتمبر 23140.40، أغسطس 21673.75،
  يونيو 21579.50، أبريل 20634.30، يناير 18253.80، مارس 17746.60، مايو 17536.60، يوليو 17350.05،
  فبراير 11479.10، بإجمالي 196166.35 خلال 10 أشهر (يناير إلى أكتوبر).
• Result : (Monthly Revenue from Completed Orders): October 26772.25, September 23140.40, August
  21673.75, June 21579.50, April 20634.30, January 18253.80, March 17746.60, May 17536.60, July
  17350.05, February 11479.10, for a total of 196166.35 over 10 months (January to October).


• DATE_TRUNC('month', o.order_date)::date AS month: Truncates each order date to the first day of
  its month and casts it as a date type to group orders monthly.
• SUM(oi.quantity * oi.unit_price) AS revenue: Calculates total revenue by multiplying item quantity
  by unit price and summing the totals for each month.
• FROM orders o JOIN order_items oi ON o.order_id = oi.order_id: Links each order header to its
  corresponding line items.
• WHERE o.status = 'completed': Filters the dataset to include only completed orders.
• GROUP BY month: Aggregates the revenue figures by each truncated month.
• ORDER BY revenue DESC: Sorts the monthly results in descending order (DESC) from highest to lowest
  revenue.
*/




/*
Task 2
يعرض أعلى 5 مدن من حيث الإيراد من الطلبات المكتملة، مع عدد الطلبات المكتملة في كل مدينة.
Returns the top 5 cities by revenue from completed orders, along with each city's number of
completed orders.
*/

select c.city ,
       sum(oi.quantity*oi.unit_price)as revenue ,
       count(distinct o.order_id) as completed_order
from customers c
join orders o on c.customer_id=o.customer_id
join order_items oi on o.order_id=oi.order_id
where o.status='completed'
group by c.city
order by revenue desc
limit 5;

/*
التفسير

• النتيجة : (أعلى 5 مدن إيرادا): الرياض في المركز الأول بإيراد 50943.20 من 88 طلبا مكتملا، تليها
  جدة (32875.85 من 58 طلبا)، ثم الدمام (19590.45 من 34 طلبا)، ثم المدينة المنورة (19289.70 من 25
  طلبا)، ثم الخبر (14482.25 من 25 طلبا).
• Result : (Top 5 Revenue-Generating Cities): Riyadh leads with 50943.20 in revenue from 88
  completed orders, followed by Jeddah (32875.85 from 58 orders), Dammam (19590.45 from 34), Madinah
  (19289.70 from 25), and Al Khobar (14482.25 from 25).


• SELECT c.city: Displays the city name from the customers table.
• SUM(oi.quantity * oi.unit_price) AS revenue: Calculates the total revenue generated from all items
  sold in each city.
• COUNT(DISTINCT o.order_id) AS completed_order: Counts unique completed orders per city, using
  DISTINCT to prevent double-counting orders that contain multiple line items.
• JOIN orders o & JOIN order_items oi: Connects customers to their orders, and orders to their
  individual item details.
• WHERE o.status = 'completed': Filters the data to include only completed orders.
• GROUP BY c.city: Aggregates the revenue and order counts by city.
• ORDER BY revenue DESC LIMIT 5: Sorts the cities from highest to lowest revenue and restricts the
  output to the top 5 cities.
*/





/*
Task 3
يعرض إجمالي الخصم الممنوح لكل فئة في الطلبات المكتملة،
حيث الخصم = الكمية × (سعر المنتج − السعر المباع).
ملاحظة: سعر المنتج هنا هو السعر الحالي في جدول المنتجات.
Returns the total discount granted per category in completed orders,
where discount = quantity × (list price − unit price).
Note: the list price is the product's current price in the products table.
*/

select p.category ,
       sum(oi.quantity*(p.price-oi.unit_price)) as discount
from products p 
join order_items oi on oi.product_id=p.product_id
join orders o on o.order_id=oi.order_id
where o.status = 'completed'
group by p.category;

/*
التفسير


• النتيجة : (الخصم الممنوح لكل فئة): الإلكترونيات 4718.05، المنزل 1864.60، الرياضة 1066.60،
  الإكسسوارات 768.50، الأزياء 729.25، الكتب 452.65.
• Result : (Discount Granted per Category): Electronics 4718.05, Home 1864.60, Sports 1066.60,
  Accessories 768.50, Fashion 729.25, Books 452.65.


• SELECT p.category: Displays each product category from the products table.
• SUM(oi.quantity * (p.price - oi.unit_price)) AS discount: Calculates the total discount by finding
  the difference between the original product price (p.price) and the actual sold price
  (oi.unit_price), multiplying by the quantity sold, and summing the result per category.
• JOIN order_items oi & JOIN orders o: Connects products to their order line items, and line items
  to their respective order headers.
• WHERE o.status = 'completed': Filters the records to include only completed orders.
• GROUP BY p.category: Aggregates the total discount amount for each product category.
*/




/*
Task 4
يقوم هذا الاستعلام بدمج جداول المنتجات وعناصر الطلبات والطلبات لحساب إجمالي الوحدات المباعة فعليا من
الطلبات المكتملة فقط للمنتجات التي يقل مخزونها عن 30 وحدة، ثم يعرض المنتجات التي تجاوزت مبيعاتها 10
وحدات مرتبة تنازليا من الأكثر مبيعا لتحديد أولوية إعادة الطلب.
This query joins the products, order_items, and orders tables to calculate the total units sold from
completed orders only for products with stock below 30. It then keeps products with more than 10
units sold and sorts them from the most sold to the least to prioritize restocking.

*/
select p.product_id,
       p.product_name,
       p.category,
       p.stock_quantity,
       sum(oi.quantity) as total_sold
from products p
join order_items oi on oi.product_id = p.product_id
join orders o       on o.order_id    = oi.order_id
where p.stock_quantity < 30
  and o.status = 'completed'
group by p.product_id, p.product_name, p.category, p.stock_quantity
having sum(oi.quantity) > 10
order by total_sold desc;

/*
التفسير

• النتيجة : (منتجات مخزونها منخفض وطلبها مرتفع): 7 منتجات مخزونها أقل من 30 وانباع منها أكثر من 10
  وحدات، وأكثرها مبيعا القميص القطني وكرة القدم بـ 26 وحدة لكل منهما.
• Result : (Low-Stock, High-Demand Products): 7 products have stock under 30 and sold more than 10
  units, with Cotton T-shirt and Football selling the most at 26 units each.


• SELECT p.product_id, p.product_name, p.category, p.stock_quantity, SUM(oi.quantity) AS total_sold:
  Displays the product ID, name, category, current stock level, and total units sold.
• FROM products p JOIN order_items oi ON oi.product_id = p.product_id: Links each product to its
  sales lines in the order items table.
• JOIN orders o ON o.order_id = oi.order_id: Links each sales line to its order, so the order status
  can be checked.
• WHERE p.stock_quantity < 30 AND o.status = 'completed': Keeps only products with stock under 30
  units, and counts only sales from completed orders.
• GROUP BY p.product_id, p.product_name, p.category, p.stock_quantity: Groups the sales lines by
  each individual product.
• HAVING SUM(oi.quantity) > 10: Keeps only products whose total units sold exceed 10. HAVING is used
  instead of WHERE because the condition is on an aggregate.
• ORDER BY total_sold DESC: Sorts the products from the most sold to the least sold, so the most
  urgent restocking appears first.
*/











/* ============================================================
  القسم 5 | العملاء والمخاطر
============================================================ */
/*
Task 1
يقوم هذا الاستعلام بدمج جدولي العملاء والطلبات لحساب إجمالي الطلبات وعدد الطلبات الملغاة لكل
مدينة، ثم يستخرج النسبة المئوية للطلبات الملغاة من إجمالي طلبات كل مدينة مقربةً إلى خانة عشرية واحدة.
Cancellation rate per city: this query joins the customers and orders tables to calculate the
total number of orders and cancelled orders per city, then computes the percentage of cancelled
orders out of the total orders for each city, rounded to one decimal place.
*/

select c.city,
       count(*) as total_orders,
       count(*) filter (where o.status = 'cancelled') as cancelled_orders,
       round(100.0 * count(*) filter (where o.status = 'cancelled')/ count(*), 1) as cancelled_pct
from customers c
join orders o on o.customer_id = c.customer_id
group by c.city;

/*
التفسير

• النتيجة : (نسبة الإلغاء لكل مدينة): المدينة المنورة 24.4% (10 من 41)، الطائف 21.7% (5 من 23)، أبها
  21.1% (4 من 19)، الأحساء 20.0% (6 من 30)، الخبر 15.9% (7 من 44)، حائل 15.4% (2 من 13)، الجبيل
  13.3% (2 من 15)، تبوك 12.1% (4 من 33)، الرياض 11.8% (15 من 127)، جدة 11.3% (9 من 80)، الدمام 9.8%
  (4 من 41)، مكة المكرمة 8.8% (3 من 34). المعدل العام 14.2% (71 من 500).

• Result : (Cancellation Rate per City): Madinah 24.4% (10 of 41), Taif 21.7% (5 of 23), Abha 21.1%
  (4 of 19), Al Ahsa 20.0% (6 of 30), Al Khobar 15.9% (7 of 44), Hail 15.4% (2 of 13), Jubail 13.3%
  (2 of 15), Tabuk 12.1% (4 of 33), Riyadh 11.8% (15 of 127), Jeddah 11.3% (9 of 80), Dammam 9.8% (4
  of 41), Makkah 8.8% (3 of 34). The overall rate is 14.2% (71 of 500).


• SELECT c.city: Displays the city name from the customers table.
• COUNT(*) AS total_orders: Counts all orders placed in each city, across all statuses.
• COUNT(*) FILTER (WHERE o.status = 'cancelled') AS cancelled_orders: Counts only the cancelled
  orders per city. FILTER applies the condition to this aggregate alone, so it replaces the longer
  SUM(CASE WHEN ...) pattern.
• ROUND(100.0 * ... / COUNT(*), 1) AS cancelled_pct: Divides cancelled orders by total orders,
  multiplies by 100 to get a percentage, and rounds to one decimal place. Using 100.0 (not 100)
  avoids integer division, which would round the result down to 0.
• FROM customers c JOIN orders o ON o.customer_id = c.customer_id: Connects each customer to their
  orders. Customers with no orders are excluded because this is an inner JOIN.
• GROUP BY c.city: Groups the results by city so each aggregate is calculated per city.


*/








/*
Task 2
يعرض المدينة الأعلى إيرادا في كل فئة من الطلبات المكتملة فقط،
ويعرض أكثر من مدينة في حال التعادل.
Returns the top-earning city in each category from completed orders only,
and returns more than one city in case of a tie.
*/

WITH Category_City_Revenue AS (
    SELECT 
        p.category,
        c.city,
        SUM(oi.quantity * oi.unit_price) AS total_revenue,
        RANK() OVER (
            PARTITION BY p.category 
            ORDER BY SUM(oi.quantity * oi.unit_price) DESC
        ) AS rnk
    FROM products p
    JOIN order_items oi ON p.product_id = oi.product_id
    JOIN orders o ON oi.order_id = o.order_id
    JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.status = 'completed'
    GROUP BY p.category, c.city
)
SELECT 
    category, 
    city, 
    total_revenue
FROM Category_City_Revenue
WHERE rnk = 1
ORDER BY total_revenue DESC;
/*
التفسير

• النتيجة : (أعلى مدينة إيرادا في كل فئة): الرياض هي الأعلى في الفئات الست كلها: الإلكترونيات
  19682.10، المنزل 10660.95، الرياضة 7710.25، الأزياء 5773.80، الإكسسوارات 4159.70، الكتب 2956.40.

• Result : (Top Revenue City per Category): Riyadh is the top city in all six categories:
  Electronics 19682.10, Home 10660.95, Sports 7710.25, Fashion 5773.80, Accessories 4159.70, Books
  2956.40.


• WITH Category_City_Revenue AS (...): Creates a temporary result set that calculates total revenue
  per city within each product category by joining products, order_items, orders, and customers.
• WHERE o.status = 'completed': Ensures only completed orders are included in the revenue
  calculations.
• RANK() OVER (PARTITION BY p.category ORDER BY SUM(...) DESC) AS rnk: Ranks cities from highest to
  lowest revenue independently within each category (PARTITION BY p.category), assigning rank 1 to
  the top city.
• SELECT category, city, total_revenue ... WHERE rnk = 1: Filters the final output to display only
  the #1 top-earning city for each category, sorted by total revenue.

*/







/*
Task 3
يعرض عدد العملاء وإجمالي إنفاقهم في كل شريحة من الطلبات المكتملة، مع إبقاء العملاء
بدون طلبات في شريحة العملاء الجدد أو قليلي الإنفاق.
Returns the customer count and total spending per segment from completed orders, keeping
customers with no orders in New / Low spend.

VIP              : 2000 or more
Regular          : 500 to less than 2000
New / Low spend  : less than 500
*/

WITH CustomerSpending AS (
    SELECT c.customer_id,
        COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_spent
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
      AND o.status = 'completed'
    LEFT JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id
)
SELECT CASE 
        WHEN total_spent >= 2000 THEN 'VIP'
        WHEN total_spent >= 500 THEN 'Regular'
        ELSE 'New / Low spend'
    END AS customer_segment,
    COUNT(customer_id) AS customer_count,
    ROUND(SUM(total_spent), 2) AS segment_revenue
FROM CustomerSpending
GROUP BY customer_segment
ORDER BY segment_revenue DESC;



/*
التفسير


• النتيجة : (شرائح العملاء): كبار العملاء  34 عميلا بإنفاق 113926.95، العملاء العاديون 65 عميلا
  بإنفاق 75680.30، العملاء الجدد أو قليلو الإنفاق 51 عميلا بإنفاق 6559.10، بإجمالي 150 عميلا
  و196166.35 إيرادا.
• Result : (Customer Segments): VIP 34 customers spending 113926.95, Regular 65 customers spending
  75680.30, New / Low spend 51 customers spending 6559.10, for a total of 150 customers and
  196166.35 in revenue.

• WITH CustomerSpending AS (...): Calculates the total spend per customer from completed orders.
  Using LEFT JOIN with COALESCE(..., 0) ensures that registered customers with zero completed orders
  are still included with a spend of 0.
• CASE WHEN ... AS customer_segment: Categorizes each customer into VIP (2000 or more), Regular (500
  to less than 2000), or New / Low spend (less than 500).
• COUNT(customer_id) AS customer_count: Counts the total number of customers falling into each tier.
• ROUND(SUM(total_spent), 2) AS segment_revenue: Sums the total revenue generated by each customer
  segment.
• GROUP BY customer_segment & ORDER BY segment_revenue DESC: Aggregates the metrics by segment and
  sorts them from the highest-grossing tier to the lowest.

*/












/* ============================================================
التوصيات 
============================================================ */
/*
التوصية 1: إعادة طلب المنتجات السبعة ذات المخزون المنخفض والطلب المرتفع

النتيجة: 7 منتجات مخزونها أقل من 30 وحدة وانباع من كل منها أكثر من 10 وحدات في الطلبات المكتملة.
الأكثر إلحاحا القميص القطني مخزونه 9 ومبيعاته 26، وطقم الدمبل مخزونه 9 ومبيعاته 18،
والمكتب الواقف مخزونه 10 ومبيعاته 18. وثلاثة من المنتجات السبعة في فئة الرياضة.

الإجراء: إعادة طلب هذه المنتجات أولا، وتحديد حد إعادة الطلب لكل منتج بناء على متوسط
مبيعاته الشهرية بدل رقم ثابت هو 30 وحدة.

Recommendation 1: Restock the 7 low-stock, high-demand products

Finding: 7 products have stock under 30 and more than 10 completed units sold. The most urgent are
Cotton T-shirt (9 in stock, 26 sold), Dumbbell Set (9 in stock, 18 sold) and Standing Desk (10 in
stock, 18 sold). Sports has 3 of the 7.

Action: Reorder these first, and set each product's reorder point from its average monthly
sales instead of a flat 30 units.

المتابعة: متابعة مدة تغطية المخزون للمنتجات السبعة بعد إعادة الطلب.
Measure: track how many months of sales each of the 7 products' stock covers after reordering.





التوصية 2: حماية كبار العملاء ورفع إنفاق العملاء العاديين

النتيجة: 34 عميلا من كبار العملاء، أي 22.7 في المئة من العملاء، يولدون 113926.95 وهو 58.1 في المئة
من الإيراد المكتمل البالغ 196166.35. والعملاء العاديون وعددهم 65 يولدون 75680.30 بنسبة
38.6 في المئة، والعملاء الجدد أو قليلو الإنفاق وعددهم 51 يولدون 6559.10 بنسبة 3.3 في المئة.

الإجراء: إطلاق برنامج ولاء لكبار العملاء، وتقديم عروض حزم للعملاء العاديين لرفع قيمة طلباتهم.

Recommendation 2: Protect VIP customers and upsell the Regular segment

Finding: 34 VIP customers (22.7% of customers) generate 113,926.95, which is 58.1% of completed
revenue (196,166.35). 65 Regular customers generate 75,680.30 (38.6%), and 51 New / Low spend
customers generate 6,559.10 (3.3%).

Action: Launch a loyalty program for the VIP group and bundle offers for Regular customers to raise
order value.

المتابعة: قياس احتفاظ كبار العملاء ومتوسط قيمة طلب العملاء العاديين شهريا.
Measure: track VIP retention and the average order value of Regular customers month over month.




التوصية 3: التحقيق في الإلغاءات في المدن الأعلى نسبة

النتيجة: نسبة الإلغاء العامة 14.2 في المئة، أي 71 طلبا من أصل 500. المدينة المنورة 24.4 في المئة،
والطائف 21.7 في المئة، وأبها 21.1 في المئة، والأحساء 20.0 في المئة، وكلها عند 20 في المئة أو أعلى.
الرياض لديها أكبر عدد من الإلغاءات وهو 15، لكن نسبتها 11.8 في المئة وهي أقل من المتوسط،
وكذلك جدة بنسبة 11.3 في المئة.

الإجراء: مراجعة التوصيل والتنفيذ في المدينة المنورة أولا لأنها الأكبر حجما بين المدن الأربع
بواقع 41 طلبا، ثم متابعة الطائف وأبها والأحساء، فأعداد طلباتها صغيرة ونسبها أقل ثباتا.

Recommendation 3: Investigate cancellations in the four highest-rate cities

Finding: The overall cancellation rate is 14.2% (71 of 500). Madinah (24.4%), Taif (21.7%), Abha
(21.1%) and Al Ahsa (20.0%) are at 20% or higher. Riyadh has the most cancellations by count (15),
but its rate (11.8%) is below average, as is Jeddah's (11.3%).

Action: Review delivery and fulfillment in Madinah first (largest sample of the four, 41 orders), 
then monitor Taif, Abha and Al Ahsa, where small order counts make the rates less stable.

المتابعة: متابعة نسبة الإلغاء الشهرية في المدينة المنورة مقارنة بالمتوسط العام 14.2 في المئة.
Measure: track Madinah's monthly cancellation rate against the 14.2% overall average.
*/
