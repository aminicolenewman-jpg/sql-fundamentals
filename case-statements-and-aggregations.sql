/* Ami Newman HW 5 SQL 198214 August 3rd 2026 */

USE Chinook
--Question 1
SELECT
	T.Name TrackName
	,MT.Name MediaName
	,CASE
		WHEN MT.MediaTypeId = 3 THEN 'Video'
		ELSE 'Audio'
		END MediaType
	,CASE
		WHEN MT.Name LIKE '%mpeg%' THEN 'MPEG'
		WHEN MT.Name LIKE '%aac%' THEN 'AAC'
		ELSE 'Unknown'
		END EncodingFormat
FROM Track T
LEFT JOIN MediaType MT
	ON MT.MediaTypeId = T.MediaTypeId
ORDER BY MT.Name

--Question 2
SELECT
	MT.Name AS [MediaTypeName]
	,COUNT(*) AS [TotalTracks]
FROM Track T
JOIN MediaType MT
	ON MT.MediaTypeId = T.MediaTypeId
GROUP BY MT.Name

--Question 3
SELECT
	E.FirstName
	,E.LastName
	,YEAR(InvoiceDate) SaleYear
	,SUM(I.Total) TotalSales
FROM Employee E
JOIN Customer C
	ON C.SupportRepId = E.EmployeeId
JOIN Invoice I
	ON I.CustomerId = C.CustomerId
GROUP BY
	E.FirstName
	,E.LastName
	,YEAR(InvoiceDate)
ORDER BY LastName, SaleYear

--Question 4
SELECT
	C.FirstName
	,C.LastName
	,MAX(Total) MaxInvoice
FROM Customer C
JOIN Invoice I
	ON I.CustomerId = C.CustomerId
GROUP BY
	C.FirstName
	,C.LastName

--Question 5
SELECT
	Country
	,PostalCode
	,CASE
		WHEN PostalCode IS NULL THEN 'Unknown'
		WHEN ISNUMERIC(PostalCode) = 1 THEN 'Yes'
		WHEN ISNUMERIC(PostalCode) = 0 THEN 'No'
		END NumericPostalCode
FROM Customer
ORDER BY NumericPostalCode, Country


--Question 6
SELECT
	FirstName
	,LastName
	,SUM(I.Total) TotalSales
FROM Customer C
JOIN Invoice I
	ON C.CustomerId = I.CustomerId
GROUP BY
	FirstName
	,LastName
HAVING SUM(I.Total) > 42
ORDER BY TotalSales DESC

--Question 7
SELECT TOP 1
	A.Name AS [TopArtist]
FROM Artist A
JOIN Album AL
	ON AL.ArtistId = A.ArtistId
JOIN Track T
	ON T.AlbumId = AL.AlbumId
GROUP BY A.Name
ORDER BY COUNT(*) DESC

--Question 8
SELECT
	FirstName
	,LastName
	,CASE
		WHEN LastName LIKE '[A-G]%' THEN 'Group1'
		WHEN LastName LIKE '[H-M]%' THEN 'Group2'
		WHEN LastName LIKE '[N-S]%' THEN 'Group3'
		WHEN LastName LIKE '[T-Z]%' THEN 'Group4'
		END CustomerGrouping
FROM Customer
ORDER BY LastName

--Question 9
SELECT
	Name AS [ArtistName]
	,COUNT(Title) AS [AlbumCount]
FROM Artist A
LEFT JOIN Album AL
	ON AL.ArtistId = A.ArtistId
GROUP BY Name
ORDER BY AlbumCount, ArtistName

--Question 10
SELECT 
	FirstName
	,LastName
	,Title
	,CASE
		WHEN Title LIKE '%Manager%' THEN 'Management'
		WHEN Title LIKE '%Sales%' THEN 'Sales'
		WHEN Title LIKE '%IT%' THEN 'Technology' 
		ELSE 'Unknown'
		END Department
FROM Employee
ORDER BY Department 



