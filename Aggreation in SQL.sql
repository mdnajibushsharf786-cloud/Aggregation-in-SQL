use world;
show tables;
select * from city;
select * from country;


-- Question 1 : Count how many cities are there in each country?

select CountryCode,count(Name) Total_Cities from city
group by CountryCode
order by Total_Cities Desc;

-- Question 2 : Display all continents having more than 30 countries.

select Continent, count(name) Total_Countries
from country
group by Continent
having Total_Countries > 30;

-- Question 3 : List regions whose total population exceeds 200 million.

select Region, sum(Population) Total from country
Group by Region
having Total > 200000000;

-- Question 4 : Find the top 5 continents by average GNP per country.

select continent, avg(gnp) Average_GNP from Country
group by continent
order by Average_GNP desc
limit 5;

-- Question 5 : Find the total number of official languages spoken in each continent.

SELECT 
    c.Continent, 
    COUNT(DISTINCT cl.Language) AS Total_Languages
FROM country c
JOIN countrylanguage cl 
    ON c.Code = cl.CountryCode
GROUP BY c.Continent
ORDER BY Total_Languages DESC;

-- Question 6 : Find the maximum and minimum GNP for each continent.

select continent , max(GNP) Max_GNP,min(GNP)Min_GNP from country
group by continent;


-- Question 7 : Find the country with the highest average city population.

select countrycode,avg(population) Highest_Average_Population from city
group by countrycode
order by Highest_Average_Population desc
limit 1;


-- Question 8 : List continents where the average city population is greater than 200,000.

select c.continent ,avg(ct.population) Avg_city_Population from country c
join city ct
on c.code=ct.countrycode
group by c.continent
having  Avg_city_Population>200000;


-- Question 9 : Find the total population and average life expectancy for each continent, ordered by average life
-- expectancy descending.

select continent, sum(population) Total_Population , avg(lifeexpectancy) Avg_Life_expectancy from country
group by continent
order by Avg_Life_expectancy desc;

-- Question 10 : Find the top 3 continents with the highest average life expectancy, but only include those where
-- the total population is over 200 million.

select continent,avg(lifeexpectancy) Avg_Life_Expectancy , sum(Population) Total_Population
from country
group by continent
having Total_Population > 200000000
order by Avg_Life_Expectancy desc
limit 3;

