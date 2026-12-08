/* Ami Newman SQL 198214 HW 6, August 8th 2026 */

USE master
IF DB_ID('MyDB_AmiNewman') IS NOT NULL
BEGIN
	ALTER DATABASE MyDB_AmiNewman SET OFFLINE WITH ROLLBACK IMMEDIATE;
	ALTER DATABASE MyDB_AmiNewman SET ONLINE;
	DROP DATABASE MyDB_AmiNewman
END

-- Question 1
CREATE DATABASE MyDB_AmiNewman
GO
USE MyDB_AmiNewman

-- Question 2
SELECT *
INTO Users
FROM Chinook.dbo.Customer

-- Question 3
DELETE Users
WHERE CustomerId%2 = 1

-- Question 4
UPDATE Users
SET Company = CASE
	WHEN Email LIKE '%gmail%' THEN 'Google'
	WHEN Email LIKE '%Yahoo%' THEN 'Yahoo!'
	ELSE Company
	END

-- Question 5
EXEC sp_rename 'Users.CustomerId', 'UserId', 'COLUMN'

-- Question 6
ALTER TABLE Users
ADD CONSTRAINT pk_Users PRIMARY KEY (UserId)

-- Question 7
CREATE TABLE Address (
	AddressId int IDENTITY(1,1) PRIMARY KEY
	,AddressType varchar(10)
	,AddressLine1 varchar(50)
	,City varchar(30)
	,State varchar(2)
	,UserID int
	,CreateDate datetime DEFAULT GETDATE()
)

-- Question 8
ALTER TABLE Address
ADD CONSTRAINT uc_AddressType UNIQUE(UserId,AddressType)

-- Question 9
ALTER TABLE Address
ADD CONSTRAINT fk_UserAddress FOREIGN KEY (UserId) REFERENCES Users(UserId)

-- Question 10
INSERT INTO Address (AddressType,AddressLine1,City,State,UserID)
VALUES('home','111 Elm St.','Los Angeles','CA',2)
,('home','222 Palm Ave.','San Diego','CA',4)
,('work','333 Oak Ln.','La Jolla','CA', 4)

-- Question 11
-- First query
SELECT *
FROM Address
-- Second query
SELECT *
FROM Users