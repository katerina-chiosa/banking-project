-- Run while connected to the banking database
-- Creates the schemas required for banking project
	
-- Creating schema for raw data 
	CREATE SCHEMA IF NOT EXISTS raw; 
	
-- Creating schema for cleaning 
	CREATE SCHEMA IF NOT EXISTS staging; 
	
-- Creating schema for the normalized model with keys 
	CREATE SCHEMA IF NOT EXISTS core; 
	
-- Creating schema for analysing 
	CREATE SCHEMA IF NOT EXISTS mart; 


	SELECT * 
	FROM INFORMATION_SCHEMA.SCHEMATA
	WHERE SCHEMA_NAME IN ('raw','staging', 'core', 'mart');