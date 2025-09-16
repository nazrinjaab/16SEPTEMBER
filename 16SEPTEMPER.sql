CREATE DATABASE Taskn
USE Taskn
CREATE TABLE Categories(
Id INT PRIMARY KEY IDENTITY (1,1),
Name VARCHAR(25) NOT NULL UNIQUE
)
CREATE TABLE Products(
Id INT PRIMARY KEY IDENTITY (1,1),
Name VARCHAR(25) NOT NULL UNIQUE,
Price DECIMAL (18,2) CHECK (Price >0),
Cost DECIMAL (18,2) CHECK (Cost > 0 AND Cost<Price),
CategoryId INT FOREIGN KEY REFERENCES Categories(Id) NOT NULL
)

CREATE TABLE Colors(
Id INT PRIMARY KEY IDENTITY (1,1),
Name VARCHAR(25) NOT NULL UNIQUE
)
--
CREATE TABLE ProductColors(
ProductId INT FOREIGN KEY REFERENCES Products(Id),
ColorId INT FOREIGN KEY REFERENCES Colors(Id)
)
--DROP TABLE Categories
--DROP TABLE Colors
--DROP TABLE Products
SELECT Products.Name AS [Name of Products], Categories.Name AS [Name of Category] FROM Products
JOIN Categories
ON CategoryId=Categories.Id

SELECT Products.Name AS [Name of Products], Colors.Name AS [Name of Colors] FROM Products
JOIN ProductColors
ON ProductId=ProductColors.ProductId
JOIN Colors
ON ProductColors.ColorId=Colors.Id


--------------------------------------------------------------------------------------------------------
--TASK2

CREATE TABLE Roles(
Id INT PRIMARY KEY IDENTITY (1,1),
Name NVARCHAR (25) NOT NULL
)
CREATE TABLE Users(
Id INT PRIMARY KEY IDENTITY (1,1),
Username VARCHAR (30) NOT NULL UNIQUE,
Password VARCHAR (20) NOT NULL CHECK (LEN(Password)>5),
RoleId INT FOREIGN KEY REFERENCES Roles(Id) NOT NULL
)
INSERT INTO Roles(Name)
VALUES
('CEO')
INSERT INTO Users (Username,Password, RoleId)
VALUES 
('Nazrin', 'aabbcc', 1)



--DROP TABLE Users

SELECT Users.Username, Roles.Name AS Role FROM Users
JOIN Roles
ON RoleId=Roles.Id