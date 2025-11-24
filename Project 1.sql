-- Query to show tables in md-water-services
SHOW TABLES;

-- showing the first few rolls in various tables with limit of 100
SELECT *
FROM location
LIMIT 100;

SELECT *
FROM water_quality
LIMIT 100;

SELECT *
FROM visits
LIMIT 100;

SELECT *
FROM water_source;

-- QUERY water_source to get the DISCTINCT type_of_water_source
SELECT DISTINCT type_of_water_source
FROM water_source;
-- SQL query that retrieves all records from this table where the time_in_queue is more than 500 min.
SELECT *
FROM visits
WHERE time_in_queue > 500;

-- QUERY the type_of_water_source that the time_in_queue is 500min
SELECT *
FROM water_source
WHERE source_id IN ('KiZu31337224',
'KiRu26060224',
'SoRu37646224',
'HaRu19538224',
'HaRu17383224',
'AmRu15810224',
'KiZu31086224',
'KiRu29005224',
'HaRu18687224',
'AkRu05704224',
'AmBe11043224',
'AmAs10779224',
'HaRu20810224',
'SoRu35388224',
'AkRu04093224',
'KiRu30266224',
'AmRu15470224',
'KiRu27023224',
'AmAb09223224');

-- A query to find records where the subject_quality_score is 10 and where the source was visited a second time
SELECT *
FROM water_quality
WHERE subjective_quality_score = 10
AND visit_count =2;

-- Query well_pollution table
SELECT *
FROM well_pollution;

-- Query clean results
SELECT *
FROM well_pollution
WHERE results='Clean';

-- a query that checks if the results is Clean but the biological column is > 0.01.
SELECT *
FROM well_pollution
WHERE results = 'Clean'
AND biological > 0.01;

SELECT *
FROM well_pollution
WHERE description
like '%Clean bacteria%';

-- query to update table
CREATE TABLE Updated_well_pollution
SELECT *
FROM well_pollution;

SET SQL_SAFE_UPDATES = 0;

UPDATE updated_well_pollution
SET description = 'Bacteria :E. coli'
WHERE description = 'Clean Bacteria: E. coli';

UPDATE updated_well_pollution
SET description = 'Bacteria: Giardia Lamblia'
WHERE DESCRIPTION = 'Clean Bacteria: Giardia Lamblia';

UPDATE updated_well_pollution
SET results = 'Contaminated: Biological'
WHERE biological > 0.01 
AND results = 'Clean';

SELECT *
FROM updated_well_pollution
WHERE description 
LIKE '%Clean_%'
OR (results ='Clean' AND biological >0.010);