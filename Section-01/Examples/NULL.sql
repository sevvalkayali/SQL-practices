-------------------------NULL-------------------------

DECLARE @myvar as int
--Some programming languages,would make any integer that's declared zero by default,
--not SQL Server.
SELECT @myvar

--what is null+2?
SELECT @myvar+2 
GO

--string
DECLARE @myString as nvarchar(20)

SELECT @myString

--what is first two characthers of that string?
SELECT LEFT(@myString,2)
--what is the lenght of that string?
SELECT LEN(@myString)
--what is tha data lenght for that string?
SELECT DATALENGTH(@myString)

GO

--decimal

DECLARE @myDecimal decimal(5,2)

--SELECT convert(decimal(5,2),1000)

--SELECT cast(1000 as decimal(5,2))--they will give an error

SELECT try_convert(decimal(5,2),1000)

SELECT try_cast(1000 as decimal(5,2)) --they will assign null value instead of giving an error
