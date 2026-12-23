---------------MATHEMATICAL FUNCTIONS---------------

USE SEVVAL

GO

DECLARE @myvar AS numeric(7,2)=3;

--SELECT @myvar ^2;-- incompatible in the '^' operator.

--Instead we have to use POWER command

SELECT POWER(@myvar,3);--power

SELECT SQUARE(@myvar);--square

SELECT POWER(@myvar,0.5);--square roots

SELECT SQRT(@myvar);--square root

GO

DECLARE @myvar AS numeric(7,2)=12.345;

SELECT FLOOR(@myvar) AS myFloor;--rounds down to the nearest whole number

SELECT CEILING(@myvar) AS myCeiling ;--rounds up to the nearest whole number

SELECT ROUND(@myvar,-1) AS myRound; --goes up or down to the nearest. And you tell it what the nearest thing you want is.

GO

SELECT PI() AS myPI;--pi number
SELECT EXP(1) AS e;--given power of e number

DECLARE @myvar AS numeric(7,2)=-123.456;

SELECT ABS(@myvar) AS myABS;--Absolute value (mutlak değer)
SELECT SIGN(@myvar) AS mySign;--Sign value (pozitif,negatif)

GO

SELECT RAND();--Generates a random number between 0 and 1
SELECT RAND(345678); --Generates a random number between 0 and 1 with given seed