-- PROJECT: Healthcare Data Management and Exploratory Analysis Using PostgreSQL
-- DATABASE: healthcare_analytics
-- FILE: 07_exploratory_joins.sql
-- PURPOSE: Multi-table joins for exploratory clinical and operational analysis

-- QUERY 1: Patient demographics linked with encounter details
SELECT
    p.id AS patient_id,
    p.gender,
    p.race,
    e.id AS encounter_id,
    e.encounter_class,
    e.encounter_start,
    e.total_claim_cost
FROM patients AS p
INNER JOIN encounters AS e
    ON p.id = e.patient_id
LIMIT 15;

-- QUERY 2: Encounter counts and average claim cost by gender and encounter class
SELECT
    p.gender,
	e.encounter_class,
	COUNT(e.id) AS total_encounters,
	ROUND(AVG(e.total_claim_cost), 2)
AS avg_claim_cost
FROM patients AS p
INNER JOIN encounters AS e
   ON p.id = e.patient_id
GROUP BY 
    p.gender,
	e.encounter_class
ORDER BY 
    total_encounters DESC;

-- QUERY 3: Top recorded conditions across patient gender and encounter class
SELECT 
   p.gender,
   e.encounter_class,
   c.description AS condition_description,
    COUNT(*) AS diagnosis_count
FROM patients AS p
INNER JOIN encounters AS e
    ON p.id = e.patient_id
INNER JOIN conditions AS c
    ON e.id = c.encounter_id
GROUP BY 
    p.gender,
	e.encounter_class,
	c.description
ORDER BY 
     diagnosis_count DESC
LIMIT 15;

-- QUERY 4: Medication record counts per patient, including patients with zero records
SELECT
     p.id AS patient_id,
	 p.gender,
	 COUNT(m.code) AS medications_records
FROM patients AS P
LEFT JOIN medications AS m 
    ON p.id = m.patient_id
GROUP BY
    P.id,
	p.gender
ORDER BY 
    medications_records ASC
LIMIT 15;
	 