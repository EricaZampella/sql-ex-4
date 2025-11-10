/*Find the products that have a price higher than the average price of all products*/
SELECT 
    productid, product, price
FROM
    products
WHERE
    price > (SELECT 
            AVG(price) AS AvgP
        FROM
            products);
            