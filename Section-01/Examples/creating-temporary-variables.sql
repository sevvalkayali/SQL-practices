-------------------------CREATING TEMPORARY VIEWS-------------------------


--creating an variable

DECLARE @myvar AS INT=2;

SELECT @myvar AS myVariable;

--changing the value

SET @myvar=3;

SELECT @myvar AS myVariable;

--changing the value type 2

SET @myvar=@myvar+1;

SELECT @myvar AS myVariable;

--What happens if we give it a value that's not an integer?

DECLARE @myvar2 AS INT=2.99;

SELECT @myvar2 AS myVariable; --It always goes down.

--What about negative numbers?

SET @myvar2=-2.99;

SELECT @myvar2 AS myVariable;--it rounds down towards zero

--it truncates rather than rounds.--
