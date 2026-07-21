-- ============================================
-- RUN THIS ENTIRE FILE IN ONE GO (select all, execute all / F9)
-- Creates all stored procedures (Save/Get/Delete/Filter/Check) for all 13 tables
-- Requires all 13 tables to already exist (run 01_create_all_tables.sql first)
-- ============================================

DELIMITER $$

-- ============================================
-- 1. COUNTRY
-- ============================================
CREATE PROCEDURE sp_Country_Save (
    IN p_CountryId INT,
    IN p_CountryName VARCHAR(50)
)
BEGIN
    IF p_CountryId = 0 OR p_CountryId IS NULL THEN
        INSERT INTO Country (CountryName) VALUES (p_CountryName);
        SELECT LAST_INSERT_ID() AS CountryId;
    ELSE
        UPDATE Country SET CountryName = p_CountryName WHERE CountryId = p_CountryId;
        SELECT p_CountryId AS CountryId;
    END IF;
END$$

CREATE PROCEDURE sp_Country_Get (
    IN p_CountryId INT
)
BEGIN
    IF p_CountryId = 0 OR p_CountryId IS NULL THEN
        SELECT CountryId, CountryName FROM Country ORDER BY CountryName;
    ELSE
        SELECT CountryId, CountryName FROM Country WHERE CountryId = p_CountryId;
    END IF;
END$$

CREATE PROCEDURE sp_Country_Delete (
    IN p_CountryId INT
)
BEGIN
    DELETE FROM Country WHERE CountryId = p_CountryId;
END$$

CREATE PROCEDURE sp_Country_Filter (
    IN p_CountryName VARCHAR(50)
)
BEGIN
    SELECT CountryId, CountryName FROM Country
    WHERE (p_CountryName IS NULL OR p_CountryName = '' OR CountryName LIKE CONCAT('%', p_CountryName, '%'))
    ORDER BY CountryName;
END$$

CREATE PROCEDURE sp_Country_Check (
    IN p_CountryId INT,
    IN p_CountryName VARCHAR(50)
)
BEGIN
    SELECT COUNT(*) AS DuplicateCount FROM Country
    WHERE CountryName = p_CountryName AND CountryId <> p_CountryId;
END$$


-- ============================================
-- 2. CITY
-- ============================================
CREATE PROCEDURE sp_City_Save (
    IN p_CityId INT,
    IN p_CityName VARCHAR(100),
    IN p_CountryId INT
)
BEGIN
    IF p_CityId = 0 OR p_CityId IS NULL THEN
        INSERT INTO City (CityName, CountryId) VALUES (p_CityName, p_CountryId);
        SELECT LAST_INSERT_ID() AS CityId;
    ELSE
        UPDATE City SET CityName = p_CityName, CountryId = p_CountryId WHERE CityId = p_CityId;
        SELECT p_CityId AS CityId;
    END IF;
END$$

CREATE PROCEDURE sp_City_Get (
    IN p_CityId INT
)
BEGIN
    IF p_CityId = 0 OR p_CityId IS NULL THEN
        SELECT c.CityId, c.CityName, c.CountryId, co.CountryName
        FROM City c INNER JOIN Country co ON co.CountryId = c.CountryId
        ORDER BY c.CityName;
    ELSE
        SELECT c.CityId, c.CityName, c.CountryId, co.CountryName
        FROM City c INNER JOIN Country co ON co.CountryId = c.CountryId
        WHERE c.CityId = p_CityId;
    END IF;
END$$

CREATE PROCEDURE sp_City_Delete (
    IN p_CityId INT
)
BEGIN
    DELETE FROM City WHERE CityId = p_CityId;
END$$

CREATE PROCEDURE sp_City_Filter (
    IN p_CityName VARCHAR(100),
    IN p_CountryId INT
)
BEGIN
    SELECT c.CityId, c.CityName, c.CountryId, co.CountryName
    FROM City c INNER JOIN Country co ON co.CountryId = c.CountryId
    WHERE (p_CityName IS NULL OR p_CityName = '' OR c.CityName LIKE CONCAT('%', p_CityName, '%'))
      AND (p_CountryId IS NULL OR p_CountryId = 0 OR c.CountryId = p_CountryId)
    ORDER BY c.CityName;
END$$

CREATE PROCEDURE sp_City_Check (
    IN p_CityId INT,
    IN p_CityName VARCHAR(100),
    IN p_CountryId INT
)
BEGIN
    SELECT COUNT(*) AS DuplicateCount FROM City
    WHERE CityName = p_CityName AND CountryId = p_CountryId AND CityId <> p_CityId;
END$$


-- ============================================
-- 3. AIRLINE
-- ============================================
CREATE PROCEDURE sp_Airline_Save (
    IN p_AirlineId INT,
    IN p_AirlineName VARCHAR(100),
    IN p_AirlineLogo MEDIUMBLOB
)
BEGIN
    IF p_AirlineId = 0 OR p_AirlineId IS NULL THEN
        INSERT INTO Airline (AirlineName, AirlineLogo) VALUES (p_AirlineName, p_AirlineLogo);
        SELECT LAST_INSERT_ID() AS AirlineId;
    ELSE
        UPDATE Airline SET AirlineName = p_AirlineName, AirlineLogo = p_AirlineLogo WHERE AirlineId = p_AirlineId;
        SELECT p_AirlineId AS AirlineId;
    END IF;
END$$

CREATE PROCEDURE sp_Airline_SaveDetails (
    IN p_AirlineId INT,
    IN p_AirlineName VARCHAR(100)
)
BEGIN
    UPDATE Airline SET AirlineName = p_AirlineName WHERE AirlineId = p_AirlineId;
END$$

CREATE PROCEDURE sp_Airline_Get (
    IN p_AirlineId INT
)
BEGIN
    IF p_AirlineId = 0 OR p_AirlineId IS NULL THEN
        SELECT AirlineId, AirlineName FROM Airline ORDER BY AirlineName;
    ELSE
        SELECT AirlineId, AirlineName FROM Airline WHERE AirlineId = p_AirlineId;
    END IF;
END$$

CREATE PROCEDURE sp_Airline_GetLogo (
    IN p_AirlineId INT
)
BEGIN
    SELECT AirlineId, AirlineLogo FROM Airline WHERE AirlineId = p_AirlineId;
END$$

CREATE PROCEDURE sp_Airline_Delete (
    IN p_AirlineId INT
)
BEGIN
    DELETE FROM Airline WHERE AirlineId = p_AirlineId;
END$$

CREATE PROCEDURE sp_Airline_Filter (
    IN p_AirlineName VARCHAR(100)
)
BEGIN
    SELECT AirlineId, AirlineName FROM Airline
    WHERE (p_AirlineName IS NULL OR p_AirlineName = '' OR AirlineName LIKE CONCAT('%', p_AirlineName, '%'))
    ORDER BY AirlineName;
END$$

CREATE PROCEDURE sp_Airline_Check (
    IN p_AirlineId INT,
    IN p_AirlineName VARCHAR(100)
)
BEGIN
    SELECT COUNT(*) AS DuplicateCount FROM Airline
    WHERE AirlineName = p_AirlineName AND AirlineId <> p_AirlineId;
END$$


-- ============================================
-- 4. AIRPORT
-- ============================================
CREATE PROCEDURE sp_Airport_Save (
    IN p_AirportId INT,
    IN p_AirportName VARCHAR(50),
    IN p_CityId INT
)
BEGIN
    IF p_AirportId = 0 OR p_AirportId IS NULL THEN
        INSERT INTO Airport (AirportName, CityId) VALUES (p_AirportName, p_CityId);
        SELECT LAST_INSERT_ID() AS AirportId;
    ELSE
        UPDATE Airport SET AirportName = p_AirportName, CityId = p_CityId WHERE AirportId = p_AirportId;
        SELECT p_AirportId AS AirportId;
    END IF;
END$$

CREATE PROCEDURE sp_Airport_Get (
    IN p_AirportId INT
)
BEGIN
    IF p_AirportId = 0 OR p_AirportId IS NULL THEN
        SELECT a.AirportId, a.AirportName, a.CityId, c.CityName, c.CountryId, co.CountryName
        FROM Airport a
        INNER JOIN City c ON c.CityId = a.CityId
        INNER JOIN Country co ON co.CountryId = c.CountryId
        ORDER BY a.AirportName;
    ELSE
        SELECT a.AirportId, a.AirportName, a.CityId, c.CityName, c.CountryId, co.CountryName
        FROM Airport a
        INNER JOIN City c ON c.CityId = a.CityId
        INNER JOIN Country co ON co.CountryId = c.CountryId
        WHERE a.AirportId = p_AirportId;
    END IF;
END$$

CREATE PROCEDURE sp_Airport_Delete (
    IN p_AirportId INT
)
BEGIN
    DELETE FROM Airport WHERE AirportId = p_AirportId;
END$$

CREATE PROCEDURE sp_Airport_Filter (
    IN p_AirportName VARCHAR(50),
    IN p_CityId INT,
    IN p_CountryId INT
)
BEGIN
    SELECT a.AirportId, a.AirportName, a.CityId, c.CityName, c.CountryId, co.CountryName
    FROM Airport a
    INNER JOIN City c ON c.CityId = a.CityId
    INNER JOIN Country co ON co.CountryId = c.CountryId
    WHERE (p_AirportName IS NULL OR p_AirportName = '' OR a.AirportName LIKE CONCAT('%', p_AirportName, '%'))
      AND (p_CityId IS NULL OR p_CityId = 0 OR a.CityId = p_CityId)
      AND (p_CountryId IS NULL OR p_CountryId = 0 OR c.CountryId = p_CountryId)
    ORDER BY a.AirportName;
END$$

CREATE PROCEDURE sp_Airport_Check (
    IN p_AirportId INT,
    IN p_AirportName VARCHAR(50),
    IN p_CityId INT
)
BEGIN
    SELECT COUNT(*) AS DuplicateCount FROM Airport
    WHERE AirportName = p_AirportName AND CityId = p_CityId AND AirportId <> p_AirportId;
END$$


-- ============================================
-- 5. FLIGHT
-- ============================================
CREATE PROCEDURE sp_Flight_Save (
    IN p_FlightId INT,
    IN p_DepartureAirportId INT,
    IN p_ArrivalAirportId INT,
    IN p_DepartureCityId INT,
    IN p_DestinationCityId INT,
    IN p_AirlineId INT,
    IN p_DepartureTime TIME,
    IN p_ArrivalTime TIME,
    IN p_Duration VARCHAR(50),
    IN p_TotalSeats INT
)
BEGIN
    IF p_FlightId = 0 OR p_FlightId IS NULL THEN
        INSERT INTO Flight (
            DepartureAirportId, ArrivalAirportId, DepartureCityId,
            DestinationCityId, AirlineId, DepartureTime, ArrivalTime,
            Duration, TotalSeats
        )
        VALUES (
            p_DepartureAirportId, p_ArrivalAirportId, p_DepartureCityId,
            p_DestinationCityId, p_AirlineId, p_DepartureTime, p_ArrivalTime,
            p_Duration, p_TotalSeats
        );
        SELECT LAST_INSERT_ID() AS FlightId;
    ELSE
        UPDATE Flight
        SET DepartureAirportId = p_DepartureAirportId,
            ArrivalAirportId = p_ArrivalAirportId,
            DepartureCityId = p_DepartureCityId,
            DestinationCityId = p_DestinationCityId,
            AirlineId = p_AirlineId,
            DepartureTime = p_DepartureTime,
            ArrivalTime = p_ArrivalTime,
            Duration = p_Duration,
            TotalSeats = p_TotalSeats
        WHERE FlightId = p_FlightId;
        SELECT p_FlightId AS FlightId;
    END IF;
END$$

CREATE PROCEDURE sp_Flight_Get (
    IN p_FlightId INT
)
BEGIN
    IF p_FlightId = 0 OR p_FlightId IS NULL THEN
        SELECT f.FlightId,
               f.DepartureAirportId, depA.AirportName AS DepartureAirportName,
               f.ArrivalAirportId, arrA.AirportName AS ArrivalAirportName,
               f.DepartureCityId, depC.CityName AS DepartureCityName,
               f.DestinationCityId, dstC.CityName AS DestinationCityName,
               f.AirlineId, al.AirlineName,
               f.DepartureTime, f.ArrivalTime, f.Duration, f.TotalSeats
        FROM Flight f
        INNER JOIN Airport depA ON depA.AirportId = f.DepartureAirportId
        INNER JOIN Airport arrA ON arrA.AirportId = f.ArrivalAirportId
        INNER JOIN City depC ON depC.CityId = f.DepartureCityId
        INNER JOIN City dstC ON dstC.CityId = f.DestinationCityId
        INNER JOIN Airline al ON al.AirlineId = f.AirlineId
        ORDER BY f.DepartureTime;
    ELSE
        SELECT f.FlightId,
               f.DepartureAirportId, depA.AirportName AS DepartureAirportName,
               f.ArrivalAirportId, arrA.AirportName AS ArrivalAirportName,
               f.DepartureCityId, depC.CityName AS DepartureCityName,
               f.DestinationCityId, dstC.CityName AS DestinationCityName,
               f.AirlineId, al.AirlineName,
               f.DepartureTime, f.ArrivalTime, f.Duration, f.TotalSeats
        FROM Flight f
        INNER JOIN Airport depA ON depA.AirportId = f.DepartureAirportId
        INNER JOIN Airport arrA ON arrA.AirportId = f.ArrivalAirportId
        INNER JOIN City depC ON depC.CityId = f.DepartureCityId
        INNER JOIN City dstC ON dstC.CityId = f.DestinationCityId
        INNER JOIN Airline al ON al.AirlineId = f.AirlineId
        WHERE f.FlightId = p_FlightId;
    END IF;
END$$

CREATE PROCEDURE sp_Flight_Delete (
    IN p_FlightId INT
)
BEGIN
    DELETE FROM Flight WHERE FlightId = p_FlightId;
END$$

CREATE PROCEDURE sp_Flight_Filter (
    IN p_DepartureCityId INT,
    IN p_DestinationCityId INT,
    IN p_AirlineId INT,
    IN p_DepartureAirportId INT,
    IN p_ArrivalAirportId INT
)
BEGIN
    SELECT f.FlightId,
           f.DepartureAirportId, depA.AirportName AS DepartureAirportName,
           f.ArrivalAirportId, arrA.AirportName AS ArrivalAirportName,
           f.DepartureCityId, depC.CityName AS DepartureCityName,
           f.DestinationCityId, dstC.CityName AS DestinationCityName,
           f.AirlineId, al.AirlineName,
           f.DepartureTime, f.ArrivalTime, f.Duration, f.TotalSeats
    FROM Flight f
    INNER JOIN Airport depA ON depA.AirportId = f.DepartureAirportId
    INNER JOIN Airport arrA ON arrA.AirportId = f.ArrivalAirportId
    INNER JOIN City depC ON depC.CityId = f.DepartureCityId
    INNER JOIN City dstC ON dstC.CityId = f.DestinationCityId
    INNER JOIN Airline al ON al.AirlineId = f.AirlineId
    WHERE (p_DepartureCityId IS NULL OR p_DepartureCityId = 0 OR f.DepartureCityId = p_DepartureCityId)
      AND (p_DestinationCityId IS NULL OR p_DestinationCityId = 0 OR f.DestinationCityId = p_DestinationCityId)
      AND (p_AirlineId IS NULL OR p_AirlineId = 0 OR f.AirlineId = p_AirlineId)
      AND (p_DepartureAirportId IS NULL OR p_DepartureAirportId = 0 OR f.DepartureAirportId = p_DepartureAirportId)
      AND (p_ArrivalAirportId IS NULL OR p_ArrivalAirportId = 0 OR f.ArrivalAirportId = p_ArrivalAirportId)
    ORDER BY f.DepartureTime;
END$$

CREATE PROCEDURE sp_Flight_Check (
    IN p_FlightId INT,
    IN p_DepartureAirportId INT,
    IN p_ArrivalAirportId INT,
    IN p_AirlineId INT,
    IN p_DepartureTime TIME
)
BEGIN
    SELECT COUNT(*) AS DuplicateCount FROM Flight
    WHERE DepartureAirportId = p_DepartureAirportId
      AND ArrivalAirportId = p_ArrivalAirportId
      AND AirlineId = p_AirlineId
      AND DepartureTime = p_DepartureTime
      AND FlightId <> p_FlightId;
END$$


-- ============================================
-- 6. PASSENGER AGE GROUP
-- ============================================
CREATE PROCEDURE sp_PassengerAgeGroup_Save (
    IN p_GroupId INT,
    IN p_GroupName VARCHAR(50)
)
BEGIN
    IF p_GroupId = 0 OR p_GroupId IS NULL THEN
        INSERT INTO PassengerAgeGroup (GroupName) VALUES (p_GroupName);
        SELECT LAST_INSERT_ID() AS GroupId;
    ELSE
        UPDATE PassengerAgeGroup SET GroupName = p_GroupName WHERE GroupId = p_GroupId;
        SELECT p_GroupId AS GroupId;
    END IF;
END$$

CREATE PROCEDURE sp_PassengerAgeGroup_Get (
    IN p_GroupId INT
)
BEGIN
    IF p_GroupId = 0 OR p_GroupId IS NULL THEN
        SELECT GroupId, GroupName FROM PassengerAgeGroup ORDER BY GroupName;
    ELSE
        SELECT GroupId, GroupName FROM PassengerAgeGroup WHERE GroupId = p_GroupId;
    END IF;
END$$

CREATE PROCEDURE sp_PassengerAgeGroup_Delete (
    IN p_GroupId INT
)
BEGIN
    DELETE FROM PassengerAgeGroup WHERE GroupId = p_GroupId;
END$$

CREATE PROCEDURE sp_PassengerAgeGroup_Filter (
    IN p_GroupName VARCHAR(50)
)
BEGIN
    SELECT GroupId, GroupName FROM PassengerAgeGroup
    WHERE (p_GroupName IS NULL OR p_GroupName = '' OR GroupName LIKE CONCAT('%', p_GroupName, '%'))
    ORDER BY GroupName;
END$$

CREATE PROCEDURE sp_PassengerAgeGroup_Check (
    IN p_GroupId INT,
    IN p_GroupName VARCHAR(50)
)
BEGIN
    SELECT COUNT(*) AS DuplicateCount FROM PassengerAgeGroup
    WHERE GroupName = p_GroupName AND GroupId <> p_GroupId;
END$$


-- ============================================
-- 7. TRAVEL DOCUMENTS
-- ============================================
CREATE PROCEDURE sp_TravelDocuments_Save (
    IN p_DocumentId INT,
    IN p_DocumentName VARCHAR(50),
    IN p_DocumentExpiry DATETIME
)
BEGIN
    IF p_DocumentId = 0 OR p_DocumentId IS NULL THEN
        INSERT INTO TravelDocuments (DocumentName, DocumentExpiry) VALUES (p_DocumentName, p_DocumentExpiry);
        SELECT LAST_INSERT_ID() AS DocumentId;
    ELSE
        UPDATE TravelDocuments SET DocumentName = p_DocumentName, DocumentExpiry = p_DocumentExpiry WHERE DocumentId = p_DocumentId;
        SELECT p_DocumentId AS DocumentId;
    END IF;
END$$

CREATE PROCEDURE sp_TravelDocuments_Get (
    IN p_DocumentId INT
)
BEGIN
    IF p_DocumentId = 0 OR p_DocumentId IS NULL THEN
        SELECT DocumentId, DocumentName, DocumentExpiry FROM TravelDocuments ORDER BY DocumentName;
    ELSE
        SELECT DocumentId, DocumentName, DocumentExpiry FROM TravelDocuments WHERE DocumentId = p_DocumentId;
    END IF;
END$$

CREATE PROCEDURE sp_TravelDocuments_Delete (
    IN p_DocumentId INT
)
BEGIN
    DELETE FROM TravelDocuments WHERE DocumentId = p_DocumentId;
END$$

CREATE PROCEDURE sp_TravelDocuments_Filter (
    IN p_DocumentName VARCHAR(50),
    IN p_ExpiryFrom DATETIME,
    IN p_ExpiryTo DATETIME
)
BEGIN
    SELECT DocumentId, DocumentName, DocumentExpiry FROM TravelDocuments
    WHERE (p_DocumentName IS NULL OR p_DocumentName = '' OR DocumentName LIKE CONCAT('%', p_DocumentName, '%'))
      AND (p_ExpiryFrom IS NULL OR DocumentExpiry >= p_ExpiryFrom)
      AND (p_ExpiryTo IS NULL OR DocumentExpiry <= p_ExpiryTo)
    ORDER BY DocumentName;
END$$

CREATE PROCEDURE sp_TravelDocuments_Check (
    IN p_DocumentId INT,
    IN p_DocumentName VARCHAR(50)
)
BEGIN
    SELECT COUNT(*) AS DuplicateCount FROM TravelDocuments
    WHERE DocumentName = p_DocumentName AND DocumentId <> p_DocumentId;
END$$


-- ============================================
-- 8. BOOKING CLASS
-- ============================================
CREATE PROCEDURE sp_BookingClass_Save (
    IN p_ClassId INT,
    IN p_ClassName VARCHAR(50)
)
BEGIN
    IF p_ClassId = 0 OR p_ClassId IS NULL THEN
        INSERT INTO BookingClass (ClassName) VALUES (p_ClassName);
        SELECT LAST_INSERT_ID() AS ClassId;
    ELSE
        UPDATE BookingClass SET ClassName = p_ClassName WHERE ClassId = p_ClassId;
        SELECT p_ClassId AS ClassId;
    END IF;
END$$

CREATE PROCEDURE sp_BookingClass_Get (
    IN p_ClassId INT
)
BEGIN
    IF p_ClassId = 0 OR p_ClassId IS NULL THEN
        SELECT ClassId, ClassName FROM BookingClass ORDER BY ClassName;
    ELSE
        SELECT ClassId, ClassName FROM BookingClass WHERE ClassId = p_ClassId;
    END IF;
END$$

CREATE PROCEDURE sp_BookingClass_Delete (
    IN p_ClassId INT
)
BEGIN
    DELETE FROM BookingClass WHERE ClassId = p_ClassId;
END$$

CREATE PROCEDURE sp_BookingClass_Filter (
    IN p_ClassName VARCHAR(50)
)
BEGIN
    SELECT ClassId, ClassName FROM BookingClass
    WHERE (p_ClassName IS NULL OR p_ClassName = '' OR ClassName LIKE CONCAT('%', p_ClassName, '%'))
    ORDER BY ClassName;
END$$

CREATE PROCEDURE sp_BookingClass_Check (
    IN p_ClassId INT,
    IN p_ClassName VARCHAR(50)
)
BEGIN
    SELECT COUNT(*) AS DuplicateCount FROM BookingClass
    WHERE ClassName = p_ClassName AND ClassId <> p_ClassId;
END$$


-- ============================================
-- 9. PASSENGER DETAILS
-- ============================================
CREATE PROCEDURE sp_PassengerDetails_Save (
    IN p_PassengerId INT,
    IN p_BookingClassId INT,
    IN p_DocumentId INT,
    IN p_FirstName VARCHAR(50),
    IN p_MiddleName VARCHAR(50),
    IN p_LastName VARCHAR(50),
    IN p_Gender VARCHAR(50),
    IN p_DOB DATE,
    IN p_AgeGroupId INT
)
BEGIN
    IF p_PassengerId = 0 OR p_PassengerId IS NULL THEN
        INSERT INTO PassengerDetails (
            BookingClassId, DocumentId, FirstName, MiddleName,
            LastName, Gender, DOB, AgeGroupId
        )
        VALUES (
            p_BookingClassId, p_DocumentId, p_FirstName, p_MiddleName,
            p_LastName, p_Gender, p_DOB, p_AgeGroupId
        );
        SELECT LAST_INSERT_ID() AS PassengerId;
    ELSE
        UPDATE PassengerDetails
        SET BookingClassId = p_BookingClassId,
            DocumentId = p_DocumentId,
            FirstName = p_FirstName,
            MiddleName = p_MiddleName,
            LastName = p_LastName,
            Gender = p_Gender,
            DOB = p_DOB,
            AgeGroupId = p_AgeGroupId
        WHERE PassengerId = p_PassengerId;
        SELECT p_PassengerId AS PassengerId;
    END IF;
END$$

CREATE PROCEDURE sp_PassengerDetails_Get (
    IN p_PassengerId INT
)
BEGIN
    IF p_PassengerId = 0 OR p_PassengerId IS NULL THEN
        SELECT p.PassengerId,
               p.BookingClassId, bc.ClassName,
               p.DocumentId, td.DocumentName,
               p.FirstName, p.MiddleName, p.LastName,
               p.Gender, p.DOB,
               p.AgeGroupId, ag.GroupName
        FROM PassengerDetails p
        INNER JOIN BookingClass bc ON bc.ClassId = p.BookingClassId
        INNER JOIN TravelDocuments td ON td.DocumentId = p.DocumentId
        INNER JOIN PassengerAgeGroup ag ON ag.GroupId = p.AgeGroupId
        ORDER BY p.LastName, p.FirstName;
    ELSE
        SELECT p.PassengerId,
               p.BookingClassId, bc.ClassName,
               p.DocumentId, td.DocumentName,
               p.FirstName, p.MiddleName, p.LastName,
               p.Gender, p.DOB,
               p.AgeGroupId, ag.GroupName
        FROM PassengerDetails p
        INNER JOIN BookingClass bc ON bc.ClassId = p.BookingClassId
        INNER JOIN TravelDocuments td ON td.DocumentId = p.DocumentId
        INNER JOIN PassengerAgeGroup ag ON ag.GroupId = p.AgeGroupId
        WHERE p.PassengerId = p_PassengerId;
    END IF;
END$$

CREATE PROCEDURE sp_PassengerDetails_Delete (
    IN p_PassengerId INT
)
BEGIN
    DELETE FROM PassengerDetails WHERE PassengerId = p_PassengerId;
END$$

CREATE PROCEDURE sp_PassengerDetails_Filter (
    IN p_FirstName VARCHAR(50),
    IN p_LastName VARCHAR(50),
    IN p_BookingClassId INT,
    IN p_AgeGroupId INT,
    IN p_Gender VARCHAR(50)
)
BEGIN
    SELECT p.PassengerId,
           p.BookingClassId, bc.ClassName,
           p.DocumentId, td.DocumentName,
           p.FirstName, p.MiddleName, p.LastName,
           p.Gender, p.DOB,
           p.AgeGroupId, ag.GroupName
    FROM PassengerDetails p
    INNER JOIN BookingClass bc ON bc.ClassId = p.BookingClassId
    INNER JOIN TravelDocuments td ON td.DocumentId = p.DocumentId
    INNER JOIN PassengerAgeGroup ag ON ag.GroupId = p.AgeGroupId
    WHERE (p_FirstName IS NULL OR p_FirstName = '' OR p.FirstName LIKE CONCAT('%', p_FirstName, '%'))
      AND (p_LastName IS NULL OR p_LastName = '' OR p.LastName LIKE CONCAT('%', p_LastName, '%'))
      AND (p_BookingClassId IS NULL OR p_BookingClassId = 0 OR p.BookingClassId = p_BookingClassId)
      AND (p_AgeGroupId IS NULL OR p_AgeGroupId = 0 OR p.AgeGroupId = p_AgeGroupId)
      AND (p_Gender IS NULL OR p_Gender = '' OR p.Gender = p_Gender)
    ORDER BY p.LastName, p.FirstName;
END$$

CREATE PROCEDURE sp_PassengerDetails_Check (
    IN p_PassengerId INT,
    IN p_FirstName VARCHAR(50),
    IN p_LastName VARCHAR(50),
    IN p_DOB DATE
)
BEGIN
    SELECT COUNT(*) AS DuplicateCount FROM PassengerDetails
    WHERE FirstName = p_FirstName AND LastName = p_LastName AND DOB = p_DOB AND PassengerId <> p_PassengerId;
END$$


-- ============================================
-- 10. BOOKING TYPE
-- ============================================
CREATE PROCEDURE sp_BookingType_Save (
    IN p_TypeId INT,
    IN p_TypeName VARCHAR(50)
)
BEGIN
    IF p_TypeId = 0 OR p_TypeId IS NULL THEN
        INSERT INTO BookingType (TypeName) VALUES (p_TypeName);
        SELECT LAST_INSERT_ID() AS TypeId;
    ELSE
        UPDATE BookingType SET TypeName = p_TypeName WHERE TypeId = p_TypeId;
        SELECT p_TypeId AS TypeId;
    END IF;
END$$

CREATE PROCEDURE sp_BookingType_Get (
    IN p_TypeId INT
)
BEGIN
    IF p_TypeId = 0 OR p_TypeId IS NULL THEN
        SELECT TypeId, TypeName FROM BookingType ORDER BY TypeName;
    ELSE
        SELECT TypeId, TypeName FROM BookingType WHERE TypeId = p_TypeId;
    END IF;
END$$

CREATE PROCEDURE sp_BookingType_Delete (
    IN p_TypeId INT
)
BEGIN
    DELETE FROM BookingType WHERE TypeId = p_TypeId;
END$$

CREATE PROCEDURE sp_BookingType_Filter (
    IN p_TypeName VARCHAR(50)
)
BEGIN
    SELECT TypeId, TypeName FROM BookingType
    WHERE (p_TypeName IS NULL OR p_TypeName = '' OR TypeName LIKE CONCAT('%', p_TypeName, '%'))
    ORDER BY TypeName;
END$$

CREATE PROCEDURE sp_BookingType_Check (
    IN p_TypeId INT,
    IN p_TypeName VARCHAR(50)
)
BEGIN
    SELECT COUNT(*) AS DuplicateCount FROM BookingType
    WHERE TypeName = p_TypeName AND TypeId <> p_TypeId;
END$$


-- ============================================
-- 11. PAYMENT METHOD
-- ============================================
CREATE PROCEDURE sp_PaymentMethod_Save (
    IN p_MethodId INT,
    IN p_MethodName VARCHAR(50)
)
BEGIN
    IF p_MethodId = 0 OR p_MethodId IS NULL THEN
        INSERT INTO PaymentMethod (MethodName) VALUES (p_MethodName);
        SELECT LAST_INSERT_ID() AS MethodId;
    ELSE
        UPDATE PaymentMethod SET MethodName = p_MethodName WHERE MethodId = p_MethodId;
        SELECT p_MethodId AS MethodId;
    END IF;
END$$

CREATE PROCEDURE sp_PaymentMethod_Get (
    IN p_MethodId INT
)
BEGIN
    IF p_MethodId = 0 OR p_MethodId IS NULL THEN
        SELECT MethodId, MethodName FROM PaymentMethod ORDER BY MethodName;
    ELSE
        SELECT MethodId, MethodName FROM PaymentMethod WHERE MethodId = p_MethodId;
    END IF;
END$$

CREATE PROCEDURE sp_PaymentMethod_Delete (
    IN p_MethodId INT
)
BEGIN
    DELETE FROM PaymentMethod WHERE MethodId = p_MethodId;
END$$

CREATE PROCEDURE sp_PaymentMethod_Filter (
    IN p_MethodName VARCHAR(50)
)
BEGIN
    SELECT MethodId, MethodName FROM PaymentMethod
    WHERE (p_MethodName IS NULL OR p_MethodName = '' OR MethodName LIKE CONCAT('%', p_MethodName, '%'))
    ORDER BY MethodName;
END$$

CREATE PROCEDURE sp_PaymentMethod_Check (
    IN p_MethodId INT,
    IN p_MethodName VARCHAR(50)
)
BEGIN
    SELECT COUNT(*) AS DuplicateCount FROM PaymentMethod
    WHERE MethodName = p_MethodName AND MethodId <> p_MethodId;
END$$


-- ============================================
-- 12. FLIGHT CLASS
-- ============================================
CREATE PROCEDURE sp_FlightClass_Save (
    IN p_FlightClassId INT,
    IN p_FlightId INT,
    IN p_NoOfSeats INT,
    IN p_Price DECIMAL(10,2),
    IN p_Currency VARCHAR(5),
    IN p_BookingClassId INT
)
BEGIN
    IF p_FlightClassId = 0 OR p_FlightClassId IS NULL THEN
        INSERT INTO FlightClass (FlightId, NoOfSeats, Price, Currency, BookingClassId)
        VALUES (p_FlightId, p_NoOfSeats, p_Price, p_Currency, p_BookingClassId);
        SELECT LAST_INSERT_ID() AS FlightClassId;
    ELSE
        UPDATE FlightClass
        SET FlightId = p_FlightId,
            NoOfSeats = p_NoOfSeats,
            Price = p_Price,
            Currency = p_Currency,
            BookingClassId = p_BookingClassId
        WHERE FlightClassId = p_FlightClassId;
        SELECT p_FlightClassId AS FlightClassId;
    END IF;
END$$

CREATE PROCEDURE sp_FlightClass_Get (
    IN p_FlightClassId INT
)
BEGIN
    IF p_FlightClassId = 0 OR p_FlightClassId IS NULL THEN
        SELECT fc.FlightClassId, fc.FlightId, fc.NoOfSeats, fc.Price, fc.Currency,
               fc.BookingClassId, bc.ClassName
        FROM FlightClass fc
        INNER JOIN Flight f ON f.FlightId = fc.FlightId
        INNER JOIN BookingClass bc ON bc.ClassId = fc.BookingClassId
        ORDER BY fc.FlightId, bc.ClassName;
    ELSE
        SELECT fc.FlightClassId, fc.FlightId, fc.NoOfSeats, fc.Price, fc.Currency,
               fc.BookingClassId, bc.ClassName
        FROM FlightClass fc
        INNER JOIN Flight f ON f.FlightId = fc.FlightId
        INNER JOIN BookingClass bc ON bc.ClassId = fc.BookingClassId
        WHERE fc.FlightClassId = p_FlightClassId;
    END IF;
END$$

CREATE PROCEDURE sp_FlightClass_Delete (
    IN p_FlightClassId INT
)
BEGIN
    DELETE FROM FlightClass WHERE FlightClassId = p_FlightClassId;
END$$

CREATE PROCEDURE sp_FlightClass_Filter (
    IN p_FlightId INT,
    IN p_BookingClassId INT,
    IN p_PriceFrom DECIMAL(10,2),
    IN p_PriceTo DECIMAL(10,2)
)
BEGIN
    SELECT fc.FlightClassId, fc.FlightId, fc.NoOfSeats, fc.Price, fc.Currency,
           fc.BookingClassId, bc.ClassName
    FROM FlightClass fc
    INNER JOIN Flight f ON f.FlightId = fc.FlightId
    INNER JOIN BookingClass bc ON bc.ClassId = fc.BookingClassId
    WHERE (p_FlightId IS NULL OR p_FlightId = 0 OR fc.FlightId = p_FlightId)
      AND (p_BookingClassId IS NULL OR p_BookingClassId = 0 OR fc.BookingClassId = p_BookingClassId)
      AND (p_PriceFrom IS NULL OR fc.Price >= p_PriceFrom)
      AND (p_PriceTo IS NULL OR fc.Price <= p_PriceTo)
    ORDER BY fc.FlightId, bc.ClassName;
END$$

CREATE PROCEDURE sp_FlightClass_Check (
    IN p_FlightClassId INT,
    IN p_FlightId INT,
    IN p_BookingClassId INT
)
BEGIN
    SELECT COUNT(*) AS DuplicateCount FROM FlightClass
    WHERE FlightId = p_FlightId AND BookingClassId = p_BookingClassId AND FlightClassId <> p_FlightClassId;
END$$


-- ============================================
-- 13. FLIGHT BOOKING
-- ============================================
CREATE PROCEDURE sp_FlightBooking_Save (
    IN p_FlightBookingId INT,
    IN p_FlightId INT,
    IN p_BookingDate DATE,
    IN p_PaymentMethodId INT,
    IN p_BookingTypeId INT,
    IN p_AgeGroupId INT,
    IN p_PassengerId INT
)
BEGIN
    IF p_FlightBookingId = 0 OR p_FlightBookingId IS NULL THEN
        INSERT INTO FlightBooking (
            FlightId, BookingDate, PaymentMethodId,
            BookingTypeId, AgeGroupId, PassengerId
        )
        VALUES (
            p_FlightId, p_BookingDate, p_PaymentMethodId,
            p_BookingTypeId, p_AgeGroupId, p_PassengerId
        );
        SELECT LAST_INSERT_ID() AS FlightBookingId;
    ELSE
        UPDATE FlightBooking
        SET FlightId = p_FlightId,
            BookingDate = p_BookingDate,
            PaymentMethodId = p_PaymentMethodId,
            BookingTypeId = p_BookingTypeId,
            AgeGroupId = p_AgeGroupId,
            PassengerId = p_PassengerId
        WHERE FlightBookingId = p_FlightBookingId;
        SELECT p_FlightBookingId AS FlightBookingId;
    END IF;
END$$

CREATE PROCEDURE sp_FlightBooking_Get (
    IN p_FlightBookingId INT
)
BEGIN
    IF p_FlightBookingId = 0 OR p_FlightBookingId IS NULL THEN
        SELECT fb.FlightBookingId, fb.FlightId, fb.BookingDate,
               fb.PaymentMethodId, pm.MethodName,
               fb.BookingTypeId, bt.TypeName,
               fb.AgeGroupId, ag.GroupName,
               fb.PassengerId, p.FirstName, p.LastName
        FROM FlightBooking fb
        INNER JOIN Flight f ON f.FlightId = fb.FlightId
        INNER JOIN PaymentMethod pm ON pm.MethodId = fb.PaymentMethodId
        INNER JOIN BookingType bt ON bt.TypeId = fb.BookingTypeId
        INNER JOIN PassengerAgeGroup ag ON ag.GroupId = fb.AgeGroupId
        INNER JOIN PassengerDetails p ON p.PassengerId = fb.PassengerId
        ORDER BY fb.BookingDate DESC;
    ELSE
        SELECT fb.FlightBookingId, fb.FlightId, fb.BookingDate,
               fb.PaymentMethodId, pm.MethodName,
               fb.BookingTypeId, bt.TypeName,
               fb.AgeGroupId, ag.GroupName,
               fb.PassengerId, p.FirstName, p.LastName
        FROM FlightBooking fb
        INNER JOIN Flight f ON f.FlightId = fb.FlightId
        INNER JOIN PaymentMethod pm ON pm.MethodId = fb.PaymentMethodId
        INNER JOIN BookingType bt ON bt.TypeId = fb.BookingTypeId
        INNER JOIN PassengerAgeGroup ag ON ag.GroupId = fb.AgeGroupId
        INNER JOIN PassengerDetails p ON p.PassengerId = fb.PassengerId
        WHERE fb.FlightBookingId = p_FlightBookingId;
    END IF;
END$$

CREATE PROCEDURE sp_FlightBooking_Delete (
    IN p_FlightBookingId INT
)
BEGIN
    DELETE FROM FlightBooking WHERE FlightBookingId = p_FlightBookingId;
END$$

CREATE PROCEDURE sp_FlightBooking_Filter (
    IN p_FlightId INT,
    IN p_PassengerId INT,
    IN p_BookingTypeId INT,
    IN p_PaymentMethodId INT,
    IN p_DateFrom DATE,
    IN p_DateTo DATE
)
BEGIN
    SELECT fb.FlightBookingId, fb.FlightId, fb.BookingDate,
           fb.PaymentMethodId, pm.MethodName,
           fb.BookingTypeId, bt.TypeName,
           fb.AgeGroupId, ag.GroupName,
           fb.PassengerId, p.FirstName, p.LastName
    FROM FlightBooking fb
    INNER JOIN Flight f ON f.FlightId = fb.FlightId
    INNER JOIN PaymentMethod pm ON pm.MethodId = fb.PaymentMethodId
    INNER JOIN BookingType bt ON bt.TypeId = fb.BookingTypeId
    INNER JOIN PassengerAgeGroup ag ON ag.GroupId = fb.AgeGroupId
    INNER JOIN PassengerDetails p ON p.PassengerId = fb.PassengerId
    WHERE (p_FlightId IS NULL OR p_FlightId = 0 OR fb.FlightId = p_FlightId)
      AND (p_PassengerId IS NULL OR p_PassengerId = 0 OR fb.PassengerId = p_PassengerId)
      AND (p_BookingTypeId IS NULL OR p_BookingTypeId = 0 OR fb.BookingTypeId = p_BookingTypeId)
      AND (p_PaymentMethodId IS NULL OR p_PaymentMethodId = 0 OR fb.PaymentMethodId = p_PaymentMethodId)
      AND (p_DateFrom IS NULL OR fb.BookingDate >= p_DateFrom)
      AND (p_DateTo IS NULL OR fb.BookingDate <= p_DateTo)
    ORDER BY fb.BookingDate DESC;
END$$

CREATE PROCEDURE sp_FlightBooking_Check (
    IN p_FlightBookingId INT,
    IN p_FlightId INT,
    IN p_PassengerId INT
)
BEGIN
    SELECT COUNT(*) AS DuplicateCount FROM FlightBooking
    WHERE FlightId = p_FlightId AND PassengerId = p_PassengerId AND FlightBookingId <> p_FlightBookingId;
END$$

DELIMITER ;

SHOW PROCEDURE STATUS WHERE Db = DATABASE();
