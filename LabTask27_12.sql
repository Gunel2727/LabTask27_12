CREATE DATABASE DemoApp
USE DemoApp
CREATE TABLE People
(
Id INT PRIMARY KEY IDENTITY,
[Name] NVARCHAR(20),
Surname NVARCHAR(20),
PhoneNumber INT,
Email NVARCHAR(30),
Age INT,
Gender NVARCHAR(20),
HasCitizenship BIT,
CityId INT FOREIGN KEY REFERENCES Cities(Id)
)
CREATE TABLE Countries
(
Id INT PRIMARY KEY IDENTITY,
[Name] NVARCHAR(20),
Area DECIMAL(18,2)
)
CREATE TABLE Cities
(
Id INT PRIMARY KEY IDENTITY,
[Name] NVARCHAR(20),
Area DECIMAL(18,2),
CountryId INT FOREIGN KEY REFERENCES Countries(Id)
)
INSERT INTO Countries ([Name], Area)
VALUES
('Azerbaijan', 86600),
('Turkey', 783356),
('Germany', 357022);

INSERT INTO Countries (Name, Area)
VALUES
('Italy', 301340),
('Iran', 1648195),
('India', 3287263);
DELETE FROM Countries
WHERE Name = 'India';


INSERT INTO Cities ([Name], Area, CountryId)
VALUES
('Baku', 2130, 1),
('Ganja', 1100, 1),
('Istanbul', 5461, 2),
('Ankara', 24521, 2),
('Berlin', 891, 3);


INSERT INTO People
([Name], Surname, PhoneNumber, Email, Age, Gender, HasCitizenship, CityId)
VALUES
('Ali', 'Mammadov', 501234567, 'ali@mail.com', 25, 'Male', 1, 1),
('Aysel', 'Aliyeva', 507654321, 'aysel@mail.com', 22, 'Female', 1, 1),
('Mehmet', 'Yilmaz', 531111222, 'mehmet@mail.com', 30, 'Male', 1, 3),
('Anna', 'Schmidt', 49123456, 'anna@mail.com', 28, 'Female', 1, 5);

CREATE VIEW PersonAndCities
AS
SELECT
    p.Id AS PersonId,
    p.Name AS PersonName,
    p.Surname,
    p.Age,
    p.Gender,
    ci.Name AS CityName,
    c.Name AS CountryName,
    c.Area AS CountryArea
FROM Countries c
JOIN Cities ci ON ci.CountryId = c.Id
JOIN People p ON p.CityId = ci.Id;

SELECT Name, Area FROM Countries
ORDER BY Area;

SELECT *
FROM Cities
ORDER BY Name DESC;

SELECT COUNT(*) FROM Countries
WHERE Area>20000

SELECT MAX(Area) AS MaxArea FROM Countries 
WHERE [Name] LIKE 'I%';

SELECT [Name], Area
FROM Countries
UNION
SELECT [Name], Area
FROM Cities;

SELECT 
    c.Name AS CityName,
    COUNT(p.Id) AS PeopleCount
FROM Cities c
JOIN People p ON p.CityId = c.Id
GROUP BY c.Name;

SELECT c.Name,COUNT(p.Id) FROM Cities c
JOIN People p
ON p.CityId=c.Id
GROUP BY c.Name
HAVING COUNT(p.Id)>50000;


CREATE DATABASE Company
USE Company
CREATE TABLE Customers
(
CustomerId INT PRIMARY KEY IDENTITY,
CustomerName NVARCHAR(255),
ContactName NVARCHAR (255),
Address NVARCHAR(255),
City NVARCHAR(100),
PostalCode NVARCHAR(20),
Country NVARCHAR(100)
);





