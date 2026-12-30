-------------------------STRINGS-------------------------
--CHAR -ASCII 1 byte
--VARCHAR -ASCII 1 byte
--NCHAR -UNICODE 2 bytes
--NVARCHAR -UNICODE 2 bytes



DECLARE @chrMyCharacthers as char(10)

SET @chrMyCharacthers ='HelloThereee'--it curtails the lenght of the value so it stops at the 10th characther

SELECT @chrMyCharacthers as myString, len(@chrMyCharacthers) as myLenght, DATALENGTH(@chrMyCharacthers) as myDataLenght;

GO

/*
+----------------+----------------------+----------------------+
| Feature        | CHAR                 | VARCHAR              |
+----------------+----------------------+----------------------+
| Length         | Fixed                | Variable             |
| Storage        | Fixed length         | Variable length      |
| Performance    | Good for fixed data  | Good for variable    |
| Usage          | Country codes, IDs   | Names, emails,       |
|                |                      | addresses            |
+----------------+----------------------+----------------------+
*/ 

DECLARE @chrMyCharacthers as varchar(10)

SET @chrMyCharacthers ='HelloThereee'--it curtails the lenght of the value so it stops at the 10th characther

SELECT @chrMyCharacthers as myString, len(@chrMyCharacthers) as myLenght, DATALENGTH(@chrMyCharacthers) as myDataLenght;

GO--results are the same with the char


--NCHAR

DECLARE @chrMyCharacthers as nchar(10)

SET @chrMyCharacthers ='HelloThereee'--it curtails the lenght of the value so it stops at the 10th characther

SELECT @chrMyCharacthers as myString, len(@chrMyCharacthers) as myLenght, DATALENGTH(@chrMyCharacthers) as myDataLenght;

GO 
--datalenght is 20, because every single Unicode character takes two bytes to store.

--NVARCHAR

DECLARE @chrMyCharacthers as nvarchar(10)

SET @chrMyCharacthers = N'ࢢᲝᵊﮝ'--you can put unicode symbols and using prefix N to make the string unicode
--Hedefin Unicode olması, kaynağın da otomatik olarak Unicode olmasını sağlamaz.


SELECT @chrMyCharacthers as myString, len(@chrMyCharacthers) as myLenght, DATALENGTH(@chrMyCharacthers) as myDataLenght;

GO

  ---------------STRING FUNCTIONS---------------
DECLARE @chrASCII as varchar(10)='hellothere'
DECLARE @chrUNICODE as nvarchar(10)=N'hȺllo'

select left(@chrASCII,2) as myASCII,right(@chrUNICODE,2) as myUNICODE

select substring(@chrASCII,3,2) AS middleletters--t-sql is NOT zero based so the first letter is 1.

SET @chrASCII =' hello '

select ltrim(@chrASCII) as LTRIM
select rtrim(@chrASCII) as RTRIM
select ltrim(rtrim(@chrASCII)) as TRIM

--replacing the letters 'l' with upper-case 'L'

SELECT REPLACE(@chrASCII,'l','L') as REPLACE

SELECT UPPER(@chrASCII) as UPPER
SELECT LOWER(@chrASCII) as LOWER
  

-------------------------JOINING TWO STRINGS TOGETHER-------------------------

DECLARE @firstname as nvarchar(20)
DECLARE @middlename as nvarchar(20)
DECLARE @lastname as nvarchar(20)

SET @firstname = 'John'
SET @middlename = 'Walker'
SET @lastname = 'Smith'

--to combine the full name in a column we need to use "+" 

SELECT @firstname+' '+@middlename+' '+@lastname as FullName

-- what if there's no middle name?

SET @middlename =NULL

SELECT @firstname+' '+@middlename+' '+@lastname as FullName
--If we add anything to a null,the answer will return null.

SELECT @firstname+ iif(@middlename is null,'',' '+@middlename)+@lastname as FullName
--this iif expression means if middlename is null,return an empty string('')  
--Otherwise, returns a space followed by @middlename.

SELECT @firstname+CASE WHEN @middlename IS NULL THEN '' ELSE ' '+@middlename END+' '+@lastname AS FullName
--another way of doing exactly the same thing with CASE WHEN operator.

SELECT @firstname+' '+coalesce(@middlename,'')+' '+@lastname as FullName
--also another way of doing it.
--COALESCE in T-SQL returns the first non-NULL expression from a list of expressions.

SELECT CONCAT(@firstname,' '+@middlename,' '+@lastname) as FullName
--What concat does is it takes as many arguments as you like and if any single argument is null
--it diregards it

-------------------------JOINING A STRING TO A NUMBER-------------------------

--select 'my number is: '+1234--Conversion failed when converting

--we have to explicitly convert it

--CONVERT
SELECT 'My Number Is: '+ CONVERT(VARCHAR(20),4567)

--CAST
SELECT 'My Number Is: '+CAST(4567 AS VARCHAR(20))



SELECT 'My Salary Is: $'+CONVERT(VARCHAR(20),3456.7)--works,but not well

--FORMAT
SELECT 'My Salary Is: '+ FORMAT(3456.7,'C')--it needs to know how we want to format it.

--what if we want the price in pounds?
SELECT 'My Salary Is: '+ FORMAT(3456.7,'C','en-GB')-- with a third optional parameter called culture


/* STANDARD NUMERIC FORMAT STRINGS

________________________		________________________
|Format    | Name      |		|Format    | Name      |
|----------|-----------|		|----------|-----------|
|'C' or 'c'| Currency  |		|'N' or 'n'|Number     |
|----------|-----------|		|----------|-----------|
|'D' or 'd'| Decimal   |		|'P' or 'p'|Percent    |
|----------|-----------|		|----------|-----------|
|'E' or 'e'|Expoential |		|'R' or 'r'|Round-trip |
|----------|-----------|		|----------|-----------|
|'F' or 'f'|Fixed-point|		|'X' or 'x'|Hexadecimal|
|----------|-----------|		|----------|-----------|
|'G' or 'g'|General    |
|----------|-----------|
*/
