/*
====================================================
Practice Activity Number 4
Topic: Converting Between Number Types
====================================================
*/


select system_type_id, column_id, system_type_id*1.0000 / column_id as Calculation
from sys.all_columns;

--Please round the fractions in the Calculation column down to the next whole number

select system_type_id, column_id,FLOOR( system_type_id*1.0000 / column_id )as Calculation
from sys.all_columns;

--Please round the fractions up

select system_type_id, column_id,CEILING( system_type_id*1.0000 / column_id )as Calculation
from sys.all_columns;

--Please round the fractions to the nearest one decimal place

select system_type_id, column_id,ROUND( system_type_id*1.0000 / column_id,1 )as Calculation
from sys.all_columns;

--Multiply the first field, system_type_id, by 2, and then convert it to a tiniyint.
--If it doesn't work, instead of converting it using CONVERT or CAST, use the functions TRY_CONVERT or TRY_CAST instead 
-- these give a NULL if the conversion doesn't work properly.

select system_type_id, try_convert(tinyint,system_type_id*2) as Calculation
from sys.all_columns;
