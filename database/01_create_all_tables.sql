-- ============================================
-- RUN THIS ENTIRE FILE IN ONE GO (select all, execute all)
-- Creates all 13 tables in correct foreign-key dependency order
-- ============================================

CREATE TABLE Country (
    CountryId INT(20) NOT NULL AUTO_INCREMENT PRIMARY KEY,
    CountryName VARCHAR(50) NOT NULL
);

CREATE TABLE City (
    CityId INT(20) NOT NULL AUTO_INCREMENT PRIMARY KEY,
    CityName VARCHAR(100) NOT NULL,
    CountryId INT(20) NOT NULL,
    CONSTRAINT fk_City_Country FOREIGN KEY (CountryId) REFERENCES Country(CountryId)
);

CREATE TABLE Airline (
    AirlineId INT(20) NOT NULL AUTO_INCREMENT PRIMARY KEY,
    AirlineName VARCHAR(100) NOT NULL,
    AirlineLogo MEDIUMBLOB NULL
);

CREATE TABLE Airport (
    AirportId INT(20) NOT NULL AUTO_INCREMENT PRIMARY KEY,
    AirportName VARCHAR(50) NOT NULL,
    CityId INT(20) NOT NULL,
    CONSTRAINT fk_Airport_City FOREIGN KEY (CityId) REFERENCES City(CityId)
);

CREATE TABLE Flight (
    FlightId INT(20) NOT NULL AUTO_INCREMENT PRIMARY KEY,
    DepartureAirportId INT(20) NOT NULL,
    ArrivalAirportId INT(20) NOT NULL,
    DepartureCityId INT(20) NOT NULL,
    DestinationCityId INT(20) NOT NULL,
    AirlineId INT(20) NOT NULL,
    DepartureTime TIME NOT NULL,
    ArrivalTime TIME NOT NULL,
    Duration VARCHAR(50) NULL,
    TotalSeats INT(20) NOT NULL,
    CONSTRAINT fk_Flight_DepartureAirport FOREIGN KEY (DepartureAirportId) REFERENCES Airport(AirportId),
    CONSTRAINT fk_Flight_ArrivalAirport FOREIGN KEY (ArrivalAirportId) REFERENCES Airport(AirportId),
    CONSTRAINT fk_Flight_DepartureCity FOREIGN KEY (DepartureCityId) REFERENCES City(CityId),
    CONSTRAINT fk_Flight_DestinationCity FOREIGN KEY (DestinationCityId) REFERENCES City(CityId),
    CONSTRAINT fk_Flight_Airline FOREIGN KEY (AirlineId) REFERENCES Airline(AirlineId)
);

CREATE TABLE PassengerAgeGroup (
    GroupId INT(20) NOT NULL AUTO_INCREMENT PRIMARY KEY,
    GroupName VARCHAR(50) NOT NULL
);

CREATE TABLE TravelDocuments (
    DocumentId INT(20) NOT NULL AUTO_INCREMENT PRIMARY KEY,
    DocumentName VARCHAR(50) NOT NULL,
    DocumentExpiry DATETIME NULL
);

CREATE TABLE BookingClass (
    ClassId INT(20) NOT NULL AUTO_INCREMENT PRIMARY KEY,
    ClassName VARCHAR(50) NOT NULL
);

CREATE TABLE PassengerDetails (
    PassengerId INT(20) NOT NULL AUTO_INCREMENT PRIMARY KEY,
    BookingClassId INT(20) NOT NULL,
    DocumentId INT(20) NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    MiddleName VARCHAR(50) NULL,
    LastName VARCHAR(50) NOT NULL,
    Gender VARCHAR(50) NOT NULL,
    DOB DATE NOT NULL,
    AgeGroupId INT(20) NOT NULL,
    CONSTRAINT fk_Passenger_BookingClass FOREIGN KEY (BookingClassId) REFERENCES BookingClass(ClassId),
    CONSTRAINT fk_Passenger_Document FOREIGN KEY (DocumentId) REFERENCES TravelDocuments(DocumentId),
    CONSTRAINT fk_Passenger_AgeGroup FOREIGN KEY (AgeGroupId) REFERENCES PassengerAgeGroup(GroupId)
);

CREATE TABLE BookingType (
    TypeId INT(20) NOT NULL AUTO_INCREMENT PRIMARY KEY,
    TypeName VARCHAR(50) NOT NULL
);

CREATE TABLE PaymentMethod (
    MethodId INT(20) NOT NULL AUTO_INCREMENT PRIMARY KEY,
    MethodName VARCHAR(50) NOT NULL
);

CREATE TABLE FlightClass (
    FlightClassId INT(20) NOT NULL AUTO_INCREMENT PRIMARY KEY,
    FlightId INT(20) NOT NULL,
    NoOfSeats INT(20) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Currency VARCHAR(5) NOT NULL,
    BookingClassId INT(20) NOT NULL,
    CONSTRAINT fk_FlightClass_Flight FOREIGN KEY (FlightId) REFERENCES Flight(FlightId),
    CONSTRAINT fk_FlightClass_BookingClass FOREIGN KEY (BookingClassId) REFERENCES BookingClass(ClassId)
);

CREATE TABLE FlightBooking (
    FlightBookingId INT(20) NOT NULL AUTO_INCREMENT PRIMARY KEY,
    FlightId INT(20) NOT NULL,
    BookingDate DATE NOT NULL,
    PaymentMethodId INT(20) NOT NULL,
    BookingTypeId INT(20) NOT NULL,
    AgeGroupId INT(20) NOT NULL,
    PassengerId INT(20) NOT NULL,
    CONSTRAINT fk_FlightBooking_Flight FOREIGN KEY (FlightId) REFERENCES Flight(FlightId),
    CONSTRAINT fk_FlightBooking_PaymentMethod FOREIGN KEY (PaymentMethodId) REFERENCES PaymentMethod(MethodId),
    CONSTRAINT fk_FlightBooking_BookingType FOREIGN KEY (BookingTypeId) REFERENCES BookingType(TypeId),
    CONSTRAINT fk_FlightBooking_AgeGroup FOREIGN KEY (AgeGroupId) REFERENCES PassengerAgeGroup(GroupId),
    CONSTRAINT fk_FlightBooking_Passenger FOREIGN KEY (PassengerId) REFERENCES PassengerDetails(PassengerId)
);

SHOW TABLES;
