/*
====================================================
Practice Activity Number 2
Topic: Creating Tables and Inserting Data
====================================================
*/

USE
SEVVAL
GO

CREATE TABLE tblPrimeNumbers
(
intField int
);

INSERT INTO tblPrimeNumbers 
VALUES
(2),
(3),
(5),
(7),
(11);

SELECT * FROM tblPrimeNumbers;

TRUNCATE TABLE tblPrimeNumbers;

SELECT * FROM tblPrimeNumbers;

DROP TABLE tblPrimeNumbers;