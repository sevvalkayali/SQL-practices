/*
====================================================
Practice Activity Number 5
Topic: Strings
====================================================
*/

SELECT [name] from sys.all_columns

--1. Add the letter A to the end of each name.
SELECT [name]+'A' From sys.all_columns

--2. Add the letter Ⱥ to the end of each name. 

SELECT [name]+N'Ⱥ' From sys.all_columns

--3. Remove the first character from name.
SELECT substring([name],2,len([name])-1) from sys.all_columns

--4. Remove the last original character from name.

SELECT substring([name],1,len([name])-1) from sys.all_columns
