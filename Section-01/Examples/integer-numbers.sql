/*
--INTEGER NUMBERS
-------------------------
| Data type | Storage   |
|-----------|-----------|
| bigint    | 8 bytes   | [ (-2^63 , 2^63) ]
|-----------|-----------|  
| int       | 4 bytes   | [ (-2^31 , 2^31) ]
|-----------|-----------|
| smallint  | 2 byte    | [ (-30,000 , 30,000) ]
|-----------|-----------|
| tinyint   | 1 byte    | [ (0,255) [Can only store positive numbers!]
-------------------------
*/

-------------------------TINYINT-------------------------

DECLARE @myvar AS tinyint = 2;

--What happens if we make it minus?

  --SET @myvar=@myvar-3; --error for data type tinyint, value = -1

--subtracting a half.

SET @myvar=@myvar - 0.5; 

SELECT @myvar AS MyVariable; --it truncates the value after the int 

--making it minus
--SET @myvar=@myvar-3;

--SELECT @myvar AS MyVariable; --Arithmetic overflow error 


-------------------------SMALLINT-------------------------

--changing the datatype

DECLARE @myvar1 AS smallint = 2

SET @myvar1=@myvar1-3;

SELECT @myvar1 AS MyVariable;

--What if we give it a value of 2000 and we multiply that by 10?

SET @myvar1=2000;

SET @myvar1=@myvar1*10;

SELECT @myvar1 AS MyVariable; --nothing cause small int goes up to 30,000
