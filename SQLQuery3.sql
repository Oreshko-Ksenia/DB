USE master;
CREATE DATABASE O_MyBASE 
ON PRIMARY 
(
    NAME = N'O_MyBASE_mdf', 
    FILENAME = N'D:\УЧЁБА\ЛАБОРАТОРНЫЕ\4 сем\БД\лаба.№1\O_MyBASE_mdf.mdf', 
    SIZE = 10240KB, 
    MAXSIZE = UNLIMITED, 
    FILEGROWTH = 1024KB
),
FILEGROUP FG1 
(
    NAME = N'O_MyBASE_ndf', 
    FILENAME = N'D:\УЧЁБА\ЛАБОРАТОРНЫЕ\4 сем\БД\лаба.№1\O_MyBASE_ndf.ndf', 
    SIZE = 10240KB, 
    MAXSIZE = 1GB, 
    FILEGROWTH = 25%
),
(
    NAME = N'O_MyBASE_fg1_1', 
    FILENAME = N'D:\УЧЁБА\ЛАБОРАТОРНЫЕ\4 сем\БД\лаба.№1\O_MyBASE_fg1_1.ndf', 
    SIZE = 10240KB, 
    MAXSIZE = 1GB, 
    FILEGROWTH = 25%
),
(
    NAME = N'O_MyBASE_fg1_2', 
    FILENAME = N'D:\УЧЁБА\ЛАБОРАТОРНЫЕ\4 сем\БД\лаба.№1\O_MyBASE_fg1_2.ndf', 
    SIZE = 10240KB, 
    MAXSIZE = 1GB, 
    FILEGROWTH = 25%
)
LOG ON 
(
    NAME = N'O_MyBASE_log', 
    FILENAME = N'D:\УЧЁБА\ЛАБОРАТОРНЫЕ\4 сем\БД\лаба.№1\O_MyBASE_log.ldf',       
    SIZE = 10240KB,  
    MAXSIZE = 2048GB, 
    FILEGROWTH = 10%
)

USE O_MyBASE
CREATE TABLE TYPE_PROPERTY (
    ID INT PRIMARY KEY,
    NAME_TYPE_PROPERTY VARCHAR(30),
    BID DECIMAL(10,2)
) ON FG1

INSERT INTO TYPE_PROPERTY VALUES (11,'вид1', 11.12)
INSERT INTO TYPE_PROPERTY VALUES (22,'', 2.43)
INSERT INTO TYPE_PROPERTY VALUES (33,'вид3', 102.23)
INSERT INTO TYPE_PROPERTY VALUES (44,'вид4', 142.23)
INSERT INTO TYPE_PROPERTY VALUES (55,'вид5', 22.23)
INSERT INTO TYPE_PROPERTY VALUES (66, 'вид2', 23.45)
INSERT INTO TYPE_PROPERTY VALUES (77, 'вид3', 88.88)

CREATE TABLE ENTITY (
    ID INT PRIMARY KEY,
    NAME_FIRM VARCHAR(30),
    TYPE_PROPERTY VARCHAR(30),
    ADRESS VARCHAR(30),
    PHONE VARCHAR(20),
    CONTACT_PERSON VARCHAR(30)
) ON FG1

INSERT INTO ENTITY VALUES (111,'фирма1', 'вид1', 'адрес1', 'телефон1', 'контактное лицо1')
INSERT INTO ENTITY VALUES (222,'фирма2', 'вид2', 'адрес2', 'телефон2', 'контактное лицо2')
INSERT INTO ENTITY VALUES (333,'фирма3', 'вид3', 'адрес3', 'телефон3', 'контактное лицо3')
INSERT INTO ENTITY VALUES (444,'фирма1', 'вид4', 'адрес4', 'телефон4', 'контактное лицо4', 'ж')
INSERT INTO ENTITY VALUES (555,'фирма1', 'вид4', 'адрес5', 'телефон5', 'контактное лицо5','м')
INSERT INTO ENTITY VALUES (666, 'фирма1', 'вид1', 'адрес6', 'телефон6', 'контактное лицо6','ж')
INSERT INTO ENTITY VALUES (777, 'фирма1', 'вид2', 'адрес7', 'телефон7', 'контактное лицо7','ж')

CREATE TABLE CREDITS (
    ID INT PRIMARY KEY,
    ID_TYPE_PROPERTY INT,
    ID_ENTITY INT,
    SUMM DECIMAL(10,2),
    DATE_ISSUE DATE,
    DATE_RETURN DATE,
    FOREIGN KEY (ID_TYPE_PROPERTY) REFERENCES TYPE_PROPERTY (ID),
    FOREIGN KEY (ID_ENTITY) REFERENCES ENTITY (ID)
) ON FG1

INSERT INTO CREDITS VALUES (1,11,111,1000.00,'2024.02.02','2024.03.03')
INSERT INTO CREDITS VALUES (2,22,222,434.54,'2024.09.02','2024.05.03')
INSERT INTO CREDITS VALUES (3,33,333,2112.00,'2024.10.06','2024.11.07')
INSERT INTO CREDITS VALUES (4,44,444,123.00,'2024.10.06','2024.11.07')
INSERT INTO CREDITS VALUES (5,55,555,33333.00,'2024.10.06','2024.11.07')
INSERT INTO CREDITS VALUES (6, 66, 666, 500.00, '2024.04.04', '2024.05.05')
INSERT INTO CREDITS VALUES (7, 77, 777, 1000.00, '2024.06.06', '2024.07.07')

ALTER TABLE ENTITY ADD INDUSTRY VARCHAR(30)

ALTER TABLE ENTITY ADD POL NCHAR(10) DEFAULT 'м' CHECK (POL IN ('м', 'ж'))
UPDATE ENTITY SET POL='м' Where ID='222'

ALTER TABLE ENTITY DROP COLUMN INDUSTRY

SELECT * FROM ENTITY

SELECT SUMM, DATE_ISSUE FROM CREDITS

SELECT COUNT(*) FROM TYPE_PROPERTY

UPDATE CREDITS SET SUMM=123.33

UPDATE TYPE_PROPERTY SET BID=BID+1 Where NAME_TYPE_PROPERTY='вид1'

DELETE FROM CREDITS Where DATE_ISSUE='2024.02.02'



SELECT TYPE_PROPERTY.BID, CREDITS.DATE_ISSUE, CREDITS.SUMM
FROM TYPE_PROPERTY Inner join CREDITS
ON TYPE_PROPERTY.ID=CREDITS.ID_TYPE_PROPERTY

SELECT TYPE_PROPERTY.BID, CREDITS.DATE_ISSUE, CREDITS.SUMM
FROM TYPE_PROPERTY Inner join CREDITS
ON TYPE_PROPERTY.ID=CREDITS.ID_TYPE_PROPERTY And
TYPE_PROPERTY.BID Like '%1%'

SELECT TYPE_PROPERTY.BID, CREDITS.DATE_ISSUE, CREDITS.SUMM
FROM TYPE_PROPERTY, CREDITS
Where TYPE_PROPERTY.[ID]=CREDITS.ID_TYPE_PROPERTY

SELECT T1.BID, T2.DATE_ISSUE, T2.SUMM
FROM TYPE_PROPERTY As T1, CREDITS As T2
Where T1.ID=T2.ID_TYPE_PROPERTY

SELECT ENTITY.CONTACT_PERSON, CREDITS.SUMM,
Case
when (CREDITS.SUMM between 1 and 500) then 'сумма < 50'
when (CREDITS.SUMM between 500 and 1300) then 'сумма от 500 до 1300'
else 'сумма больше 1300'
end [Пределы суммы]
FROM ENTITY Inner join CREDITS
ON ENTITY.ID=CREDITS.ID_ENTITY
ORDER BY CREDITS.ID_ENTITY

SELECT isnull(ENTITY.POL, '***') AS POL,
CREDITS.DATE_ISSUE
FROM ENTITY Left Outer join CREDITS
ON ENTITY.ID=CREDITS.ID_ENTITY

SELECT * FROM ENTITY ATT FULL OUTER JOIN CREDITS AAA
ON ATT.ID=AAA.ID_ENTITY
ORDER BY AAA.ID_ENTITY,ATT.ID

SELECT count(*) FROM ENTITY ATT FULL OUTER JOIN CREDITS AAA
ON ATT.ID=AAA.ID_ENTITY
Where POL is NULL

SELECT CREDITS.DATE_ISSUE, ENTITY.ADRESS, ENTITY.PHONE
FROM CREDITS Cross join ENTITY
Where CREDITS.ID_ENTITY=ENTITY.ID



SELECT ENTITY.NAME_FIRM, TYPE_PROPERTY.NAME_TYPE_PROPERTY, CREDITS.SUMM
FROM ENTITY,TYPE_PROPERTY,CREDITS
Where ENTITY.ID = CREDITS.ID_ENTITY AND TYPE_PROPERTY.ID = CREDITS.ID_TYPE_PROPERTY 
AND ENTITY.NAME_FIRM IN (select NAME_FIRM from ENTITY where CONTACT_PERSON like '%лицо2')

SELECT ENTITY.NAME_FIRM, TYPE_PROPERTY.NAME_TYPE_PROPERTY, CREDITS.SUMM
FROM ENTITY Inner join CREDITS
ON ENTITY.ID = CREDITS.ID_ENTITY Inner join TYPE_PROPERTY
ON CREDITS.ID_TYPE_PROPERTY = TYPE_PROPERTY.ID
Where ENTITY.NAME_FIRM IN (select NAME_FIRM from ENTITY where CONTACT_PERSON like '%лицо2')

SELECT ENTITY.NAME_FIRM, TYPE_PROPERTY.NAME_TYPE_PROPERTY, CREDITS.SUMM
FROM ENTITY Inner join CREDITS
ON ENTITY.ID = CREDITS.ID_ENTITY Inner join TYPE_PROPERTY
ON CREDITS.ID_TYPE_PROPERTY = TYPE_PROPERTY.ID
Where (CONTACT_PERSON Like '%лицо2')

SELECT ID, TYPE_PROPERTY
FROM ENTITY A
Where NAME_FIRM = (select top(1) NAME_FIRM from ENTITY AA 
where AA.TYPE_PROPERTY = A.TYPE_PROPERTY
order by ID desc) ORDER BY A.ID DESC

SELECT TYPE_PROPERTY
FROM ENTITY
Where not exists (select * from TYPE_PROPERTY
where TYPE_PROPERTY.NAME_TYPE_PROPERTY = ENTITY.TYPE_PROPERTY)

SELECT TOP 1
(select avg(BID) from TYPE_PROPERTY
where NAME_TYPE_PROPERTY like 'вид%') СТАВКА,
(select avg(SUMM) from CREDITS
where ID_ENTITY like '%2%') СУММА
From TYPE_PROPERTY, CREDITS

SELECT NAME_FIRM, SUMM 
FROM ENTITY, CREDITS
Where SUMM>=ALL(select SUMM from CREDITS
where NAME_FIRM like 'фирма%')

SELECT NAME_FIRM, SUMM 
FROM ENTITY, CREDITS
Where SUMM>ANY(select SUMM from CREDITS
where NAME_FIRM like 'фирма%')



SELECT ENTITY.NAME_FIRM,
    max(SUMM)[Максимальная сумма],
    min(SUMM)[Минимальная сумма],
    avg(SUMM)[Средняя сумма],
    sum(SUMM)[Суммарная сумма],
    count(*)[Количество сумм]
FROM ENTITY Inner join CREDITS
ON ENTITY.ID = CREDITS.ID_ENTITY
GROUP BY ENTITY.NAME_FIRM

SELECT * 
FROM (select Case when SUMM between 1 and 400 then 'сумма<500'
when SUMM between 500 and 2000 then 'сумма от 500 до 2000'
else 'сумма больше 2000'
end Сумма, count(*)Количество
FROM CREDITS GROUP BY Case
when SUMM between 1 and 400 then 'сумма<500'
when SUMM between 500 and 2000 then 'сумма от 500 до 2000'
else 'сумма больше 2000'
end) AS T
ORDER BY Case Сумма
when 'сумма<500' then 3
when 'сумма от 500 до 2000' then 2
when 'сумма больше 2000' then 1
else 0
end

SELECT ENTITY.ADRESS, TYPE_PROPERTY.BID, round(avg(cast(CREDITS.SUMM as float(24))),2) AS Сумма
FROM ENTITY Inner join CREDITS 
ON ENTITY.ID = CREDITS.ID_ENTITY Inner join TYPE_PROPERTY 
ON CREDITS.ID_TYPE_PROPERTY = TYPE_PROPERTY.ID
GROUP BY ENTITY.ADRESS,
TYPE_PROPERTY.BID
ORDER BY Сумма DESC

SELECT ENTITY.NAME_FIRM, TYPE_PROPERTY.NAME_TYPE_PROPERTY, round(avg(cast(CREDITS.SUMM as float(4))),2 ) AS Сумма
FROM ENTITY Inner join CREDITS
ON ENTITY.ID = CREDITS.ID_ENTITY Inner join TYPE_PROPERTY 
ON CREDITS.ID_TYPE_PROPERTY = TYPE_PROPERTY.ID
Where ENTITY.NAME_FIRM='фирма1' or TYPE_PROPERTY.NAME_TYPE_PROPERTY='вид1'
GROUP BY ENTITY.NAME_FIRM,
TYPE_PROPERTY.NAME_TYPE_PROPERTY
ORDER BY Сумма DESC

SELECT ENTITY.PHONE, CREDITS.DATE_RETURN, avg(TYPE_PROPERTY.BID) AS [Средняя ставка]
FROM ENTITY Inner join CREDITS 
ON ENTITY.ID = CREDITS.ID_ENTITY Inner join TYPE_PROPERTY 
ON CREDITS.ID_TYPE_PROPERTY = TYPE_PROPERTY.ID 
Where ENTITY.PHONE='телефон1'
GROUP BY ENTITY.PHONE,
CREDITS.DATE_RETURN

SELECT DATE_ISSUE, count(*) [Количество фирм] 
FROM CREDITS
GROUP BY DATE_ISSUE,
SUMM
HAVING CREDITS.SUMM < 400 or CREDITS.SUMM > 2000



SELECT TYPE_PROPERTY.NAME_TYPE_PROPERTY, avg(CREDITS.SUMM) as [Средняя сумма]
FROM ENTITY Inner join CREDITS
ON ENTITY.ID = CREDITS.ID_ENTITY Inner join TYPE_PROPERTY 
ON CREDITS.ID_TYPE_PROPERTY = TYPE_PROPERTY.ID
WHERE ENTITY.NAME_FIRM = 'фирма1'
GROUP BY ROLLUP(ENTITY.NAME_FIRM, TYPE_PROPERTY.NAME_TYPE_PROPERTY)

SELECT TYPE_PROPERTY.NAME_TYPE_PROPERTY, avg(CREDITS.SUMM) as [Средняя сумма]
FROM ENTITY Inner join CREDITS
ON ENTITY.ID = CREDITS.ID_ENTITY Inner join TYPE_PROPERTY 
ON CREDITS.ID_TYPE_PROPERTY = TYPE_PROPERTY.ID
WHERE ENTITY.NAME_FIRM = 'фирма1'
GROUP BY ROLLUP(ENTITY.NAME_FIRM, TYPE_PROPERTY.NAME_TYPE_PROPERTY)

SELECT TYPE_PROPERTY.NAME_TYPE_PROPERTY, avg(CREDITS.SUMM) as [Средняя сумма]
FROM ENTITY Inner join CREDITS
ON ENTITY.ID = CREDITS.ID_ENTITY Inner join TYPE_PROPERTY 
ON CREDITS.ID_TYPE_PROPERTY = TYPE_PROPERTY.ID
WHERE ENTITY.NAME_FIRM = 'фирма1'
GROUP BY ROLLUP(ENTITY.NAME_FIRM, TYPE_PROPERTY.NAME_TYPE_PROPERTY)
UNION
SELECT TYPE_PROPERTY.NAME_TYPE_PROPERTY, avg(CREDITS.SUMM) as [Средняя сумма]
FROM ENTITY Inner join CREDITS
ON ENTITY.ID = CREDITS.ID_ENTITY Inner join TYPE_PROPERTY 
ON CREDITS.ID_TYPE_PROPERTY = TYPE_PROPERTY.ID
WHERE ENTITY.NAME_FIRM = 'фирма2'
GROUP BY ROLLUP(ENTITY.NAME_FIRM, TYPE_PROPERTY.NAME_TYPE_PROPERTY)

SELECT TYPE_PROPERTY.NAME_TYPE_PROPERTY, avg(CREDITS.SUMM) as [Средняя сумма]
FROM ENTITY Inner join CREDITS
ON ENTITY.ID = CREDITS.ID_ENTITY Inner join TYPE_PROPERTY 
ON CREDITS.ID_TYPE_PROPERTY = TYPE_PROPERTY.ID
WHERE ENTITY.NAME_FIRM = 'фирма1'
GROUP BY ROLLUP(ENTITY.NAME_FIRM, TYPE_PROPERTY.NAME_TYPE_PROPERTY)
UNION ALL
SELECT TYPE_PROPERTY.NAME_TYPE_PROPERTY, avg(CREDITS.SUMM) as [Средняя сумма]
FROM ENTITY Inner join CREDITS
ON ENTITY.ID = CREDITS.ID_ENTITY Inner join TYPE_PROPERTY 
ON CREDITS.ID_TYPE_PROPERTY = TYPE_PROPERTY.ID
WHERE ENTITY.NAME_FIRM = 'фирма2'
GROUP BY ROLLUP(ENTITY.NAME_FIRM, TYPE_PROPERTY.NAME_TYPE_PROPERTY)

SELECT TYPE_PROPERTY.NAME_TYPE_PROPERTY, avg(CREDITS.SUMM) as [Средняя сумма]
FROM ENTITY Inner join CREDITS
ON ENTITY.ID = CREDITS.ID_ENTITY Inner join TYPE_PROPERTY 
ON CREDITS.ID_TYPE_PROPERTY = TYPE_PROPERTY.ID
WHERE ENTITY.NAME_FIRM = 'фирма1'
GROUP BY ROLLUP(ENTITY.NAME_FIRM, TYPE_PROPERTY.NAME_TYPE_PROPERTY)
INTERSECT
SELECT TYPE_PROPERTY.NAME_TYPE_PROPERTY, avg(CREDITS.SUMM) as [Средняя сумма]
FROM ENTITY Inner join CREDITS
ON ENTITY.ID = CREDITS.ID_ENTITY Inner join TYPE_PROPERTY 
ON CREDITS.ID_TYPE_PROPERTY = TYPE_PROPERTY.ID
WHERE ENTITY.NAME_FIRM = 'фирма2'
GROUP BY ROLLUP(ENTITY.NAME_FIRM, TYPE_PROPERTY.NAME_TYPE_PROPERTY)

SELECT TYPE_PROPERTY.NAME_TYPE_PROPERTY, avg(CREDITS.SUMM) as [Средняя сумма]
FROM ENTITY Inner join CREDITS
ON ENTITY.ID = CREDITS.ID_ENTITY Inner join TYPE_PROPERTY 
ON CREDITS.ID_TYPE_PROPERTY = TYPE_PROPERTY.ID
WHERE ENTITY.NAME_FIRM = 'фирма1'
GROUP BY ROLLUP(ENTITY.NAME_FIRM, TYPE_PROPERTY.NAME_TYPE_PROPERTY)
EXCEPT
SELECT TYPE_PROPERTY.NAME_TYPE_PROPERTY, avg(CREDITS.SUMM) as [Средняя сумма]
FROM ENTITY Inner join CREDITS
ON ENTITY.ID = CREDITS.ID_ENTITY Inner join TYPE_PROPERTY 
ON CREDITS.ID_TYPE_PROPERTY = TYPE_PROPERTY.ID
WHERE ENTITY.NAME_FIRM = 'фирма2'
GROUP BY ROLLUP(ENTITY.NAME_FIRM, TYPE_PROPERTY.NAME_TYPE_PROPERTY)



SELECT ID[Код],
NAME_TYPE_PROPERTY[Название кредита],
BID[Ставка] from TYPE_PROPERTY

CREATE VIEW [Вид кредита]
as select ID[Код],
NAME_TYPE_PROPERTY[Название кредита],
BID[Ставка] from TYPE_PROPERTY

SELECT * from [Вид кредита]

CREATE VIEW [Количество фирм]
as select s.SUMM[Сумма],
count(f.NAME_FIRM)[Количество фирм]
FROM CREDITS s Join ENTITY f
ON s.ID_ENTITY = f.ID
GROUP BY s.SUMM

SELECT * from [Количество фирм]

CREATE VIEW [Фирмы]
as select e.ID[Код],
e.NAME_FIRM[Название фирмы]
FROM ENTITY e Where e.NAME_FIRM Like 'фирма1'

SELECT * from [Фирмы]

CREATE VIEW [Кредиты]
as select TOP 4 SUMM[Сумма],
DATE_ISSUE[Дата выпуска]
FROM CREDITS
ORDER BY DATE_ISSUE ASC

SELECT * from [Кредиты]

ALTER VIEW [Количество фирм] WITH SCHEMABINDING
as select CREDITS.SUMM[Сумма],
count(ENTITY.NAME_FIRM)[Количество фирм]
FROM dbo.ENTITY Inner join dbo.CREDITS
ON ENTITY.ID = CREDITS.ID_ENTITY
GROUP BY CREDITS.SUMM

SELECT * from [Количество фирм]




CREATE INDEX idx_ID_TYPE_PROPERTY ON TYPE_PROPERTY (ID)

CREATE INDEX idx_ID_ENTITY ON ENTITY (ID)

CREATE INDEX idx_ID_TYPE_PROPERTY ON CREDITS (ID_TYPE_PROPERTY)
CREATE INDEX idx_ID_ENTITY ON CREDITS (ID_ENTITY)

SELECT * FROM CREDITS WHERE ID_ENTITY = 123
SELECT * FROM ENTITY WHERE NAME_FIRM = 'фирма1'
SELECT * FROM CREDITS WHERE ID_ENTITY = 222 AND ID_TYPE_PROPERTY = 22
SELECT * FROM CREDITS WHERE DATE_ISSUE >= '2024-05-01' AND DATE_ISSUE <= '2024-12-31'




DECLARE @ID integer,
        @NAME_TYPE_PROPERTY varchar(50),
        @BID float;
DECLARE property_cursor CURSOR LOCAL FOR
SELECT ID, NAME_TYPE_PROPERTY, BID
FROM TYPE_PROPERTY;
OPEN property_cursor;
FETCH NEXT FROM property_cursor INTO @ID, @NAME_TYPE_PROPERTY, @BID;
WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT 'ID: ' + CAST(@ID AS varchar(50));
    PRINT 'NAME TYPE PROPERTY: ' + @NAME_TYPE_PROPERTY;
    PRINT 'BID: ' + CAST(@BID AS varchar(50));
    PRINT '---------------------';
    FETCH NEXT FROM property_cursor INTO @ID, @NAME_TYPE_PROPERTY, @BID;
END;
CLOSE property_cursor;
DEALLOCATE preporty_cursor;


DECLARE @ID integer,
        @NAME_TYPE_PROPERTY varchar(50),
        @BID float;
DECLARE PROPERTY_cursor CURSOR GLOBAL FOR
SELECT ID, NAME_TYPE_PROPERTY, BID
FROM TYPE_PROPERTY;
OPEN property_cursor;
WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT 'ID: ' + CAST(@ID AS varchar(50));
    PRINT 'NAME TYPE PROPERTY: ' + @NAME_TYPE_PROPERTY;
    PRINT 'BID: ' + CAST(@BID AS varchar(50));
    PRINT '---------------------';
    FETCH NEXT FROM property_cursor INTO @ID, @NAME_TYPE_PROPERTY, @BID;
END;
CLOSE property_cursor;
DEALLOCATE property_cursor;


DECLARE @ID integer,
        @NAME_TYPE_PROPERTY varchar(50),
        @BID float;
DECLARE property_cursor CURSOR STATIC FOR
SELECT ID, NAME_TYPE_PROPERTY, BID
FROM TYPE_PROPERTY;
OPEN property_cursor;
FETCH NEXT FROM property_cursor INTO @ID, @NAME_TYPE_PROPERTY, @BID;
WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT 'ID: ' + CAST(@ID AS varchar(50));
    PRINT 'NAME TYPE PROPERTY: ' + @NAME_TYPE_PROPERTY;
    PRINT 'BID: ' + CAST(@BID AS varchar(50));
    PRINT '---------------------';
    FETCH NEXT FROM property_cursor INTO @ID, @NAME_TYPE_PROPERTY, @BID;
END;
CLOSE property_cursor;
DEALLOCATE property_cursor;


DECLARE @ID integer,
        @NAME_TYPE_PROPERTY varchar(50),
        @BID float,
        @sql nvarchar(max);
SET @sql = N'DECLARE property_cursor CURSOR FOR SELECT ID,NAME_TYPE_PROPERTY, BID FROM TYPE_PROPERTY;';
EXEC sp_executesql @sql;
OPEN property_cursor;
FETCH NEXT FROM property_cursor INTO @ID, @NAME_TYPE_PROPERTY, @BID;
WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT 'ID: ' + CAST(@ID AS varchar(50));
    PRINT 'NAME_TYPE_PROPERTY: ' + @NAME_TYPE_PROPERTY;
    PRINT 'BID: ' + CAST(@BID AS varchar(50));
    PRINT '---------------------';
    FETCH NEXT FROM property_cursor INTO @ID, @NAME_TYPE_PROPERTY, @BID;
END;
CLOSE property_cursor;
DEALLOCATE property_cursor;



--9
BEGIN TRANSACTION;
INSERT INTO TYPE_PROPERTY (ID, NAME_TYPE_PROPERTY, BID)
VALUES (1, 'Personal', 0.08);
INSERT INTO TYPE_PROPERTY (ID, NAME_TYPE_PROPERTY, BID)
VALUES (2, 'Mortgage', 0.05);
INSERT INTO TYPE_PROPERTY (ID, NAME_TYPE_PROPERTY, BID)
VALUES (3, 'Business', 0.1);
COMMIT;



BEGIN TRANSACTION;
-- Обновление суммы кредита для клиента с кодом 1
UPDATE CREDITS
SET SUMM = SUMM + 5000
WHERE ID_ENTITY = 111;
-- Задержка в транзакции 1
WAITFOR DELAY '00:00:05';
COMMIT;
BEGIN TRANSACTION;
-- Обновление суммы кредита для клиента с кодом 2
UPDATE CREDITS
SET SUMM = SUMM - 5000
WHERE ID_ENTITY = 222;
COMMIT;


BEGIN TRANSACTION;
-- Внешняя транзакция
UPDATE ENTITY
SET TYPE_PROPERTY = 'own'
WHERE ID = 222;
SAVE TRANSACTION OuterSavepoint;
BEGIN TRANSACTION;
-- Внутренняя транзакция
UPDATE ENTITY
SET ADRESS = '%el%'
WHERE ID = 222;
SAVE TRANSACTION InnerSavepoint;
-- Некоторые проверки и логика
-- Если условие выполняется, то фиксируем внутреннюю транзакцию
IF EXISTS (SELECT * FROM ENTITY WHERE ID = 222 AND TYPE_PROPERTY = 'own')
    COMMIT TRANSACTION InnerSavepoint;
ELSE
    ROLLBACK TRANSACTION InnerSavepoint;
COMMIT TRANSACTION OuterSavepoint;







USE O_MyBASE;
GO
CREATE PROCEDURE AddTypeOfProperty
    @PropertyTypeID INT,
    @NameOfPropertyType VARCHAR(50),
    @Bid FLOAT
AS
BEGIN
    INSERT INTO TYPE_PROPERTY (ID, TYPE_PROPERTY, BID)
    VALUES (@PropertyTypeID, @NameOfPropertyType, @Bid)
END;
GO
EXEC AddTypeOfLoan @PropertyTypeID = 11, @NameOfPropertyType = 'вид1', @Bid = 11.12;


GO
CREATE PROCEDURE AddLoanClientAndProperty
    @PropertyTypeID INT,
    @NameOfPropertyType VARCHAR(50),
    @Bid FLOAT,
    @ClientCode INT,
    @ClientCompanyName VARCHAR(50),
    @TypeOfProperty VARCHAR(50),
    @Address VARCHAR(50),
    @Telephone VARCHAR(50),
    @TheContactPerson VARCHAR(50),
    @CreditCode INT,
    @Sum FLOAT,
    @DateOfIssue DATE,
    @ReturnDate DATE
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;
        
        -- Добавление записи в таблицу Types_of_loans
        INSERT INTO Types_of_loans (Loan_type_code, Name_of_loan_type, Bid)
        VALUES (@LoanTypeCode, @NameOfLoanType, @Bid);
        PRINT 'Type of loan added successfully.';
        
        -- Добавление записи в таблицу Clients
        INSERT INTO Clients (Client_code, Client_company_name, Type_of_property, Address, Telephone, TheContact_person)
        VALUES (@ClientCode, @ClientCompanyName, @TypeOfProperty, @Address, @Telephone, @TheContactPerson);
        PRINT 'Client added successfully.';
        
        -- Добавление записи в таблицу Loans
        INSERT INTO Loans (Credit_code, Client_code, Loan_type_code, Sum, Date_of_issue, Return_date)
        VALUES (@CreditCode, @ClientCode, @LoanTypeCode, @Sum, @DateOfIssue, @ReturnDate);
        PRINT 'Loan added successfully.';
        
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;
        
        PRINT 'Error occurred while adding loan, client, and loan:';
        PRINT 'Error Number: ' + CAST(ERROR_NUMBER() AS VARCHAR(10));
        PRINT 'Error Message: ' + ERROR_MESSAGE();
    END CATCH;
END;
GO
EXEC AddLoanClientAndLoan
    @LoanTypeCode = 1,
    @NameOfLoanType = 'Personal Loan',
    @Bid = 0.05,
    @ClientCode = 1,
    @ClientCompanyName = 'ABC Company',
    @TypeOfProperty = 'Private',
    @Address = '123 Main Street',
    @Telephone = '555-1234',
    @TheContactPerson = 'John Doe',
    @CreditCode = 1,
    @Sum = 10000,
    @DateOfIssue = '2023-12-01',
    @ReturnDate = '2024-06-01';






	--14
--5
--Функция, возвращающая общее количество кредитов для указанного клиента
GO
CREATE FUNCTION GetLoanCountForClient(@ClientCode INT) RETURNS INT
AS
BEGIN
    DECLARE @LoanCount INT;
    
    SELECT @LoanCount = COUNT(*) FROM Loans WHERE Client_code = @ClientCode;
    
    RETURN @LoanCount;
END;
GO
SELECT Client_code, dbo.GetLoanCountForClient(Client_code) AS LoanCount FROM Clients;
--Функция, возвращающая результат в виде таблицы с кредитами для определенного клиента
GO
CREATE FUNCTION dbo.GetLoansForClient (@ClientCode INT)
RETURNS TABLE
AS
RETURN
(
    SELECT L.Credit_code, L.Sum, L.Date_of_issue, L.Return_date
    FROM Loans L
    WHERE L.Client_code = @ClientCode
);
GO
SELECT * FROM dbo.GetLoansForClient(111);










--15
--10
CREATE TRIGGER TRG_Insert_CREDITS
ON CREDITS
FOR INSERT
AS
BEGIN
    DECLARE @Sum float;
    SELECT @Sum = SUMM FROM inserted;
    IF @Sum > 1000
    BEGIN
        PRINT 'Внимание: Сумма кредита превышает 1 000!';
    END;
END;
INSERT INTO CREDITS(ID,ID_TYPE_PROPERTY,ID_ENTITY,SUMM,DATE_ISSUE,DATE_RETURN) VALUES (88,888,456,10000,'2026-1-6','2066-3-4');

CREATE TRIGGER TRG_Delete_TYPE_PROPERTY
ON TYPE_PROPERTY
INSTEAD OF DELETE
AS
BEGIN
    DECLARE @ID int;
    SELECT @ID = ID FROM deleted;
    IF @ID = 777
    BEGIN
        RAISERROR('Нельзя удалять записи с кодом 123 из таблицы TYPE_PROPERTY!', 16, 1);
        ROLLBACK;
    END;
    ELSE
    BEGIN
        DELETE FROM TYPE_PROPERTY WHERE ID IN (SELECT ID FROM deleted);
    END;
END;
DELETE FROM TYPE_PROPERTY WHERE ID = 777;

