-- Data Cleaning


SELECT *
FROM layoffs;

-- 1. REmove Duplicates
-- 2. Standardize the Data
-- 3. Null or blank values
-- 4. Remove any columns


CREATE TABLE layoffs_staging
Like layoffs;

SELECT *
FROM layoffs_staging;



Insert layoffs_staging
select *
from layoffs;


select *,
Row_number() Over(
 Partition by company, industry,total_laid_off,percentage_laid_off,'date') As row_num
from layoffs_staging;

With duplicate_cte As
(
select *,
Row_number() Over(
 Partition by company,location, 
 industry,total_laid_off,percentage_laid_off,'date',stage,country,funds_raised_millions) As row_num
from layoffs_staging
)
Select *
From duplicate_cte
Where row_num > 1;

select *
from layoffs_staging
Where company = 'Casper';


With duplicate_cte As
(
select *,
Row_number() Over(
 Partition by company,location, 
 industry,total_laid_off,percentage_laid_off,'date',stage,country,funds_raised_millions) As row_num
from layoffs_staging
)
Delete
From duplicate_cte
Where row_num > 1;




CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


select *
from layoffs_staging2
Where row_num > 1;


Insert Into layoffs_staging2
select *,
Row_number() Over(
 Partition by company,location, 
 industry,total_laid_off,percentage_laid_off,'date',stage,country,funds_raised_millions) As row_num
from layoffs_staging;

delete 
from layoffs_staging2
Where row_num > 1;

Select *
From layoffs_staging2;

-- standardizing data

Select company,TRIM(company)
from layoffs_staging2;

Update layoffs_staging2
Set company = TRIM(company);

Select distinct industry
from layoffs_staging2;

Update layoffs_staging2
set industry = 'Crypto'
where industry like 'Crypto%';

Select distinct country, TRIM(Trailing '.' from country)
from layoffs_staging2
order by 1;

Update layoffs_staging2
set country = TRIM(Trailing '.' from country)
where country like 'United States%';

Select `date`
from layoffs_staging2;

update layoffs_staging2
set `date` = str_to_date(`date`, '%m/%d/%Y');

Alter Table layoffs_staging2
Modify column `date` date;

Select *
from layoffs_staging2
Where total_laid_off is null
And percentage_laid_off is null;

update layoffs_staging2
set industry =null
where industry = '';

Select *
from layoffs_staging2
where industry is null 
or industry = '';

Select *
from layoffs_staging2
where company like 'Bally%';

Select t1.industry, t2.industry
from layoffs_staging2 t1
join layoffs_staging2 t2
  on t1.company = t2.company
Where (t1.industry is null or t1.industry = '')
and t2.industry is not null;

Update layoffs_staging2 t1
Join layoffs_staging2 t2
     on t1.company = t2.company
set t1.industry = t2.industry
Where t1.industry is null
and t2.industry is not null;

Select *
from layoffs_staging2;

Select *
from layoffs_staging2
Where total_laid_off is null
And percentage_laid_off is null;

DELETE
from layoffs_staging2
Where total_laid_off is null
And percentage_laid_off is null;

Select *
from layoffs_staging2;

Alter Table layoffs_staging2
drop column row_num;
