/* Ami Newman SQL 198214 HW 2, July 5th 2026 */

USE Chinook

-- Question 1
SELECT
	FirstName
	,LastName
FROM Employee
WHERE ReportsTo IS NOT NULL

-- Question 2
SELECT *
FROM Customer
WHERE State <> 'CA'
	OR State IS NULL

-- Question 3
SELECT *
FROM Invoice
WHERE InvoiceDate BETWEEN '04/01/2010' AND '05/01/2010'

-- Question 4
SELECT
	Title
	,AlbumId
FROM Album
WHERE Title LIKE 'The%'

-- Question 5
SELECT *
FROM Album
WHERE Title LIKE '[^A-Z]%'

-- Question 6
SELECT
	CustomerId
	,BillingCity
	,BillingCountry
	,InvoiceDate
FROM Invoice
WHERE BillingCountry IN('Canada', 'Germany', 'France', 'Spain', 'India')
ORDER BY InvoiceDate DESC

-- Question 7
SELECT *
FROM Album
WHERE ArtistId IN(
	SELECT ArtistId
	FROM Artist
	WHERE Name LIKE '%Black%')

-- Question 8
SELECT *
FROM Track
WHERE TrackId NOT IN(
	SELECT TrackId
	FROM InvoiceLine)

-- Question 9
SELECT *
FROM Track
WHERE (MediaTypeId = 5 AND GenreId <> 1)
	OR Composer = 'Gene Simmons'

-- Question 10
SELECT *
FROM Track
WHERE AlbumId = 237
AND (Composer LIKE '%Dylan%' OR Composer LIKE '%Hendrix%')