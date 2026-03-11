use analyst;


SELECT * from movies_dataset;


# handeling the missing values 
SELECT * from movies_dataset where appropriate_for = "";

SET SQL_SAFE_UPDATES = 0;
update movies_dataset
set appropriate_for = "No rating" 
where appropriate_for = "";

update movies_dataset
set director = "Others" 
where director = "";



update movies_dataset
set language = "others" 
where language = "";

select * from movies_dataset;


select run_time from movies_dataset
where run_time  = "";

UPDATE movies_dataset
SET run_time = "87.79"
WHERE run_time IS NULL OR run_time = '';

update movies_dataset
set run_time = "107" 
where run_time = "1h 47min";

select storyline from movies_dataset
where storyline  = "";

UPDATE movies_dataset
SET Storyline = "other"
WHERE Storyline IS NULL OR run_time = '';


select writer from movies_dataset
where writer = "";


update movies_dataset
set writer = "other" 
where writer = "";



UPDATE movies_dataset
SET industry = SUBSTRING_INDEX(industry, '/', 1);

-- Popularity & Demand  --------------  analysis 
SET SQL_SAFE_UPDATES = 0;

SELECT title, downloads
FROM movies_dataset
ORDER BY downloads DESC
LIMIT 10;
-- Industry wise downloads -- top 5 in context of india
SELECT  industry, sum(downloads)
FROM movies_dataset
Group BY industry limit 5; 

-- 	download in language order 

SELECT  language,  sum(downloads)
FROM movies_dataset
Group BY language
order by sum(downloads) desc
 limit 5;

select * from movies_dataset;

Create table top_5_writers as
SELECT  writer,  sum(downloads)
FROM movies_dataset
Group BY writer
order by sum(downloads) desc
 limit 5;

 
CREATE table to_10_moviedDownloaded as
SELECT title, downloads
FROM movies_dataset
ORDER BY downloads DESC
LIMIT 10;

select * from movies_dataset;



-- ------ ------- -------- ---------- Correlation & Relationship Questions --------- ----- ----- - - -  - - - ----- - - - - -- -- - -- 
-- top IMDB  rated movies. 
	CREATE table Top_10_Rated as
	SELECT title, IMDb, downloads
	FROM movies_dataset
	ORDER BY IMDb DESC
	LIMIT 10;
    





select distinct industry from movies_dataset;


CREATE TABLE avgMoviePrice (
    industry VARCHAR(50),
    avg_ticket_price INT
);

INSERT INTO avgMoviePrice (industry, avg_ticket_price) VALUES
('Hollywood', 400),
('Tollywood', 200),
('Bollywood', 275),
('Punjabi', 200),
('Anime', 550),
('other',120);





