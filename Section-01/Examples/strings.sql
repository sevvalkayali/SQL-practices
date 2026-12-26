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