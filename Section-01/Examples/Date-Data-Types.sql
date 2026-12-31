---------------DATE DATA TYPES---------------
/*

___________________________________________________________________________
|Data Type	   |Format			  |Range		             |Storage     |
|--------------|------------------|--------------------------|------------|
|TIME		   |hh:mm:ss[.nnnnnn] |00:00:00.00000            | 3-5 bytes  |
|			   |				  |23:59:59.99999            |            |
|--------------|------------------|--------------------------|------------|
|DATE		   |YYYY-MM-DD	      |0001-01-01 TO 2079-06-06  |3 bytes     |
|			   | 				  |	                         |            |
|--------------|------------------|--------------------------|------------|
|SMALLDATETIME |YY-MM-DD hh:mm:ss |1900-01-01 TO 2079-06-06  |4 bytes     |
|              |          		  |             	         |	          |
|--------------|------------------|--------------------------|------------|
|DATETIME      |YYYY-MM-DD  	  |1753-01-01 TO 9999-12-31  |8 bytes     |
|              |hh:mm:ss[.nnn]    |                          |            |
|--------------|------------------|--------------------------|------------|
|DATETIME2     |YYYY-MM-DD        |0001-01-01 00:00:00.000000|6 to 8 bytes|
|              |hh:mm:ss[.nnnnnn] |9999-12-31 23:59:59.999999|            |
|--------------|------------------|--------------------------|------------|
|DATETIMEOFFSET|YYYY-MM-DD        |0001-01-01 00:00:00.000000|8 to 10bytes|
|              |hh:mm:ss[.nnnnnnn]|9999-12-31 23:59:59.999999|            |
|              |[+|-]hh:mm        | (in UTC)                 |            |
---------------------------------------------------------------------------

*/

DECLARE @mydate AS DATETIME = '2015-06-24 12:34:56.124'
SELECT @mydate AS MyDate

DECLARE @mydate2 AS DATETIME2= '20150624 12:34:56.124'
SELECT @mydate2 AS MyDate


SELECT datefromparts(2015,06,24) AS ThisDate
SELECT DATETIME2FROMPARTS(2015,06,24,12,34,56,124,3) AS ThatDate
SELECT year(@MyDate) as myYear, month(@MyDate) as myMonth,day(@MyDate) as myDay   


SELECT CURRENT_TIMESTAMP AS RightNow,
       SYSDATETIME() AS RightNow,
       GETDATE() AS RightNow,
       DATEADD(YEAR, 1, '2015-01-02 03:04:05') AS myYear,
       DATEPART(HOUR, '2015-01-02 03:04:05') AS myHour,
       DATEDIFF (
           SECOND,
           '2015-01-02 03:04:05',
           GETDATE()
       ) AS SecondsElapsed;

SELECT DATENAME (
           weekday,
           getdate()
       ) AS day,
       DATENAME (
           month,
           getdate()
       ) AS month,
       DATENAME (
           year,
           getdate()
       ) AS year,
       DATENAME (
           day,
           getdate()
       ) AS 'day number',
       DATENAME (
           hour,
           getdate()
       ) AS hour,
       DATENAME (
           quarter,
           getdate()
       ) AS quarter;  






