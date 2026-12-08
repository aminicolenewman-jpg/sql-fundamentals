/* Ami Newman Homework 4 SQL 198214, July 26th 2026 */

USE Chinook

-- Question 1
SELECT
	A.Name AS [ArtistName]
	,AL.Title AS [AlbumTitle]
FROM Artist AS A
JOIN Album AS AL
	ON AL.ArtistId = A.ArtistId
WHERE A.Name LIKE '[A-D]%'
ORDER BY A.Name, AL.Title

-- Question 2
SELECT
	A.Name AS [ArtistName]
	,AL.Title AS [AlbumTitle]
FROM Artist AS A
LEFT JOIN Album AS AL
	ON AL.ArtistId = A.ArtistId
WHERE A.Name LIKE '[A-D]%'
ORDER BY A.Name, AL.Title

-- Question 3
SELECT
	A.Name AS [ArtistName]
	,T.Name AS [TrackName]
FROM Artist A
JOIN Album AL
	ON AL.ArtistId = A.ArtistId
JOIN Track T
	ON T.AlbumId = Al.AlbumId
JOIN Genre G
	ON G.GenreId = T.GenreId
WHERE G.Name = 'Alternative'
ORDER BY A.Name, T.Name

-- Question 4
SELECT
	E1.FirstName
	,E2.LastName
FROM Employee E1
CROSS JOIN Employee E2

-- Question 5
SELECT
	P.Name AS [PlaylistName]
	,A.Name AS [ArtistName]
	,AL.Title AS [AlbumTitle]
	,T.Name AS [TrackName]
	,G.Name AS [GenreName]

FROM Playlist P
JOIN PlaylistTrack PT
	ON PT.PlaylistId = P.PlaylistId
JOIN Track T
	ON T.TrackId = PT.TrackId
JOIN Genre G
	ON G.GenreId = T.GenreId
JOIN Album AL
	ON AL.AlbumId = T.AlbumId
JOIN Artist A
	ON A.ArtistId = AL.ArtistId
WHERE P.Name = 'Grunge'

-- Question 6
SELECT
	Title
	,Name
	,Milliseconds/1000 AS [Seconds]

FROM Album AL
JOIN Track T
	ON T.AlbumId = AL.AlbumId
WHERE AL.Title = 'Let There Be Rock'

-- Question 7
SELECT
	E.FirstName + ' ' + E.LastName AS [CustomerRep]
	,C.Country
	,CONCAT(C.FirstName,' ', C.LastName) AS [CustomerName]
FROM Employee E
JOIN Customer C
	ON C.SupportRepId = E.EmployeeId
ORDER BY CustomerRep, C.Country

-- Question 8
SELECT
	AL.Title
	,T.Name
	,IL.InvoiceId
FROM Album AL
JOIN Track T
	ON T.AlbumId = AL.AlbumId
LEFT JOIN InvoiceLine IL
	ON IL.TrackId = T.TrackId
ORDER BY Name, InvoiceId DESC

-- Question 9
SELECT
	E.EmployeeId
	,E.LastName
	,E.FirstName
	,E.ReportsTo
	,ISNULL(M.FirstName+' '+M.LastName, 'N/A') AS [ManagerName]
FROM Employee E
LEFT JOIN Employee M
	ON M.EmployeeId = E.ReportsTo

--Question 10
SELECT
	C.LastName
	,AL.Title
	,T.Name
	,CONVERT(varchar, InvoiceDate, 103) AS [PurchaseDate]
FROM Customer C
JOIN Invoice I
	ON I.CustomerId = C.CustomerId
JOIN InvoiceLine IL
	ON IL.InvoiceId = I.InvoiceId
JOIN Track T
	ON T.TrackId = IL.TrackId
JOIN Album AL
	ON AL.AlbumId = T.AlbumId
WHERE C.FirstName = 'Julia'
	AND C.LastName = 'Barnett'
ORDER BY InvoiceDate, Title, Name








