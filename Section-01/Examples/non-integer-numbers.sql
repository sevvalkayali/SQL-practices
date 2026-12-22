
-----------------------------DECIMAL/NUMERIC-----------------------------

/*
Precision Range    Storage (Byte)
---------------------------------
1–9                5
10–19              9
20–28              13
29–38              17
*/

--We have to tell it how many of those digits are after the decimal point.

DECLARE @myvar AS decimal(7,2);-- or numeric(7,2)

--12345.67 is valid for the above

SET @myvar=12345.67

SELECT @myvar as MyVariable;

--123456.7 is NOT valid.

SET @myvar=123456.7 --Arithmetic overflow error 

SELECT @myvar as MyVariable;

GO

-----------------------------MONEY AND SMALLMONEY-----------------------------

DECLARE @myvar1 AS smallmoney=123456.7891;--if i add more decimal places 
										  --it will round it to the nearest decimal place

SELECT @myvar1 AS myVariable;

GO
-----------------------------FLOAT AND REAL-----------------------------

--DECIMAL türünden temel farkları, sayıları tam hassasiyetle değil, yaklaşık olarak saklamalarıdır.

----FLOAT
/*
nvalue		Precision Range    Storage (Byte)
---------------------------------
1-24		7 digits			4 bytes	
25-53		15 digits			8 bytes
*/

--FLOAT(24) ve REAL eşdeğerdir.
DECLARE @myvar AS float(24)=123456.7891;

SELECT @myvar AS myVariable;

GO
