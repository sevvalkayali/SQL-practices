/*
====================================================
Practice Activity Number 3
Topic: Integer Numbers
====================================================
*/

--create a variable of the data type that allows values up to 32,767, but no further
--Then assign the variable the value of 20,000

DECLARE @myvar AS smallint=20000;

--And then print out the contents of that variable.

SELECT @myvar AS MyVariable;

--Change your code so that it tries to assign the value of 200,000. 

SET @myvar=@myvar*10;

--Correct the problem by changing your variable to a data type that allows the value of 200,000, 

DECLARE @myvar1 AS INT=20000;

SET @myvar1=@myvar1*10;

SELECT @myvar1 AS MyVariable;

--Then change it back to 20,000, but change the variable to a data type that doesn't allow numbers that high.

DECLARE @myvar2 AS smallint=20000;