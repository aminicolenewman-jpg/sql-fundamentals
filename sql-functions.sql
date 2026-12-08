/* Ami Newman SQL 198214 HW 3, July 12th 2026 */

USE Chinook

-- Question 1
SELECT
	Name
	,REPLACE(Name, ' & ', ' and ') NewName
FROM Genre
WHERE Name LIKE '%&%'

--Question 2
SELECT
	CONCAT(FirstName, ' ', LastName) AS FullName
	,DAY(BirthDate) AS [Day]
	,DATENAME(MONTH, BirthDate) AS [Month]
	,YEAR(BirthDate) AS [Year]
FROM Employee

--Question 3
SELECT
	REPLACE(Title, ' ', '') AS TitleNoSpaces
	,UPPER(Title) AS [TitleUpperCase]
	,REVERSE(Title) AS [TitleReverse]
	,LEN(Title) AS [TitleLength]
	,PATINDEX('% %', Title) AS [SpaceLocation]
FROM Album

--Question 4
--Can use DATEDIFF and GETDATE to have an exact date difference and use the 8766 hours in one year similar to lecture example
SELECT
	FirstName
	,LastName
	,BirthDate
	,DATEDIFF(HOUR, BirthDate, GETDATE())/8766 AS [Age]
FROM Employee

--Question 5
SELECT
	RTRIM(SUBSTRING(Title, PATINDEX('% %', Title), LEN(Title))) AS [ShortTitle]
FROM Employee

--Question 6
SELECT 
	FirstName
	,LastName
	,LEFT(FirstName, 1) + LEFT(LastName, 1) AS [Initials]
FROM Customer
ORDER BY Initials

--Question 7
SELECT 
	FirstName
	,LastName
	,SUBSTRING(REPLACE(PHONE,'-',' '),4, LEN(Phone)) AS [Phone] --Phone column
	,ISNULL(SUBSTRING(REPLACE(FAX,'-',' '),4, LEN(Phone)), 'Unknown') AS [FAX] --Fax column
FROM Customer
WHERE Country = 'USA'
ORDER BY LastName

--Question 8
SELECT
	UPPER(CONCAT(LastName, ', ', FirstName)) AS [CustomerName]
	,ISNULL(Company, 'N/A') Company
FROM Customer
WHERE LastName LIKE '[A-M]%'
ORDER BY CustomerName

--Question 9
SELECT
	InvoiceId
	,CustomerId
	,Total
	,CAST(InvoiceDate AS Date) AS [Invoice Date] --InvoiceDate column
	,CONCAT('FY', YEAR(DATEADD(MONTH, 6, InvoiceDate))) AS [Fiscal Year] --Fiscal Year column
FROM Invoice
ORDER BY InvoiceDate DESC

--Question 10
SELECT
	IIF(Country IN('USA', 'Canada'), 'Domestic', 'International') AS [CustomerType]
	,FirstName
	,LastName
	,Country
FROM Customer
ORDER BY CustomerType, LastName