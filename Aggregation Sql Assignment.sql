USE World;
show tables;

-- Question 1 : Count how many cities are there in each country?
-- Ans 
SELECT co.Name AS Country_Name, COUNT(ci.ID) AS Total_Cities
FROM country AS co
JOIN city AS ci ON co.Code = ci.CountryCode
GROUP BY co.Name;

-- Question 2 : Display all continents having more than 30 countries
SELECT Continent AS Continent_Name, COUNT(*) AS Total_Countries
FROM country
GROUP BY Continent
HAVING COUNT(*) > 30;

-- Question 3 : List regions whose total population exceeds 200 million
-- ans 
SELECT Region AS Region_Name, SUM(Population) AS Total_Population
FROM country
GROUP BY Region
HAVING SUM(Population) > 200000000;

-- Question 4 : Find the top 5 continents by average GNP per country.
-- Ans 
SELECT Continent AS Continent_Name, AVG(GNP) AS Average_GNP
FROM country
GROUP BY Continent
ORDER BY Average_GNP DESC
LIMIT 5;

-- Question 5: Find the total number of official languages spoken in each continent.?
-- Ans 
SELECT co.Continent AS Continent_Name, COUNT(cl.Language) AS Total_Official_Languages
FROM country AS co
JOIN countrylanguage AS cl ON co.Code = cl.CountryCode
WHERE cl.IsOfficial = 'T'
GROUP BY co.Continent;

-- Question 6 : Find the maximum and minimum GNP for each continent. ?
-- Ans 
SELECT Continent AS Continent_Name, MAX(GNP) AS Maximum_GNP, MIN(GNP) AS Minimum_GNP
FROM country
GROUP BY Continent;

-- Question 7 : Find the country with the highest average city population ?
-- Ans 
SELECT co.Name AS Country_Name, AVG(ci.Population) AS Average_City_Population
FROM country AS co
JOIN city AS ci ON co.Code = ci.CountryCode
GROUP BY co.Name
ORDER BY Average_City_Population DESC
LIMIT 1;

-- Question 8 : List continents where the average city population is greater than 200,000 ?
-- Ans 
SELECT co.Continent AS Continent_Name, AVG(ci.Population) AS Average_City_Population
FROM country AS co
JOIN city AS ci ON co.Code = ci.CountryCode
GROUP BY co.Continent
HAVING AVG(ci.Population) > 200000;

-- Question 9 : Find the total population and average life expectancy for each continent, ordered by average life expectancy descending.
-- Ans 
SELECT Continent AS Continent_Name, SUM(Population) AS Total_Population, AVG(LifeExpectancy) AS Average_Life_Expectancy
FROM country
GROUP BY Continent
ORDER BY Average_Life_Expectancy DESC;

-- Question 10 : Find the top 3 continents with the highest average life expectancy, but only include those where the total population is over 200 million ?
-- Ans 
SELECT Continent AS Continent_Name, SUM(Population) AS Total_Population, AVG(LifeExpectancy) AS Average_Life_Expectancy
FROM country
GROUP BY Continent
HAVING SUM(Population) > 200000000 
ORDER BY Average_Life_Expectancy DESC
LIMIT 3;