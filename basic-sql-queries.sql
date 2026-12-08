/*
Ami Nicole Newman HW 1: Intro to SQL 198214, June 28th 2026
*/

-- Set the database
USE Chinook

-- Question 1
SELECT *
FROM Employee

--Question 2
SELECT
	FirstName
	,LastName
	,Email
FROM Employee

--Question 3
SELECT
	Name
	,Composer
	,AlbumId
FROM Track
WHERE AlbumId = 19

--Question 4
SELECT
	Name AS [Track Title]
	,Composer
	,AlbumId
FROM Track
WHERE AlbumId = 19
ORDER BY Composer, Name

--Question 5
SELECT TOP 5
	BillingCountry
	,BillingCity
	,Total
FROM Invoice
WHERE BillingCountry <> 'USA'
ORDER BY Total DESC

--Question 6
SELECT DISTINCT
	State
	,Country
FROM Customer
WHERE Country = 'USA'

--Question 7
SELECT
	CustomerId
	,BillingCity
	,BillingPostalCode
	,Total
FROM Invoice
WHERE BillingCountry = 'Germany'
	AND Total > 5
ORDER BY CustomerId, Total DESC

--Question 8
SELECT DISTINCT TOP 20
	Country AS [Country Name]
	,State AS [State or Region]
FROM Customer
ORDER BY Country, State

--Question 9
SELECT
	AlbumId
	,MediaTypeId
	,Name
FROM Track
WHERE AlbumId <= 5
	OR MediaTypeId = 2
ORDER BY AlbumId

--Question 10
SELECT
	AlbumId
	,Name
	,Milliseconds
	,UnitPrice
FROM Track
WHERE (AlbumId = 5 AND Milliseconds > 300000)
	OR UnitPrice > 0.99
ORDER BY AlbumId, Milliseconds


