# Extended statistics for correlated columns (2025-09-15)

CREATE STATISTICS s_city_country (dependencies, ndistinct)
  ON city, country FROM addresses;
ANALYZE addresses;

EXPLAIN SELECT * FROM addresses
WHERE city = 'Berlin' AND country = 'DE';
