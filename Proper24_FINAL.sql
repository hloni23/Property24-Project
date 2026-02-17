-- 1. Display all properties
SELECT * 
FROM proper24;

-- 2. CITY, PROVINCE, PROPERTY_PRICE only
SELECT CITY, PROVINCE, PROPERTY_PRICE
FROM proper24;

-- 3. All distinct provinces
SELECT DISTINCT PROVINCE
FROM proper24
ORDER BY PROVINCE;

-- 4. All properties in Gauteng
SELECT *
FROM proper24
WHERE PROVINCE = 'Gauteng';

-- 5. Properties under R1,500,000
SELECT *
FROM proper24
WHERE PROPERTY_PRICE < 1500000;

-- 6. More than 3 bedrooms
SELECT *
FROM proper24
WHERE BEDROOMS > 3;

-- 7. At least 2 parking bays
SELECT *
FROM proper24
WHERE PARKING >= 2;

-- 8. Monthly repayment > R25,000
SELECT *
FROM proper24
WHERE Monthly_Repayment > 25000;

-- 9. Most expensive → cheapest
SELECT *
FROM proper24
ORDER BY PROPERTY_PRICE DESC;

-- 10. Smallest → largest floor size
SELECT *
FROM proper24
ORDER BY FLOOR_SIZE ASC;

-- 11. Gauteng properties sorted by monthly repayment (highest first)
SELECT *
FROM proper24
WHERE PROVINCE = 'Gauteng'
ORDER BY Monthly_Repayment DESC;

-- 12. Western Cape under R3 million
SELECT *
FROM proper24
WHERE PROVINCE = 'Western Cape'
  AND PROPERTY_PRICE < 3000000;

-- 13. KZN with 3+ bedrooms
SELECT *
FROM proper24
WHERE PROVINCE = 'KwaZulu-Natal'
  AND BEDROOMS >= 3;

-- 14. Limpopo or Free State, sorted by price descending
SELECT *
FROM proper24
WHERE PROVINCE IN ('Limpopo', 'Free State')
ORDER BY PROPERTY_PRICE DESC;

-- 15. Top 10 most expensive
SELECT TOP 10 *
FROM proper24
ORDER BY PROPERTY_PRICE DESC;

-- 16. 5 cheapest
SELECT TOP 5 *
FROM proper24
ORDER BY PROPERTY_PRICE ASC;

-- 17. Top 10 largest floor size
SELECT TOP 10 *
FROM proper24
ORDER BY FLOOR_SIZE DESC;

-- 18. Province with highest priced properties (summary stats)

SELECT TOP 1 PROVINCE , MAX (PROPERTY_PRICE) AS MaxPrice
FROM proper24
GROUP BY PROVINCE
ORDER BY MaxPrice DESC;

-- 19. Most affordable cities (average price, only cities with decent sample)
SELECT TOP 10 CITY,PROVINCE,PROPERTY_PRICE
FROM proper24
ORDER BY PROPERTY_PRICE ASC;



-- 20. Required income stats for properties > R4 million
SELECT
    COUNT(*) AS ExpensivePropertiesCount,
    MIN(Min_Gross_Monthly_Income) AS LowestRequiredIncome,
    ROUND(AVG(Min_Gross_Monthly_Income), 0) AS AvgRequiredIncome,
    MAX(Min_Gross_Monthly_Income) AS HighestRequiredIncome
FROM proper24
WHERE PROPERTY_PRICE > 4000000;

SELECT Top 1
    Min_Gross_Monthly_income,
    Property_Price
FROM proper24
WHERE PROPERTY_PRICE > 4000000
Order By Min_Gross_Monthly_income ASC;