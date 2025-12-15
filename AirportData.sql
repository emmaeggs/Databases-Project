CREATE DATABASE IF NOT EXISTS flight_db;
USE flight_db;

CREATE TABLE Airport (
    airport_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50),
    country VARCHAR(50),
    airport_code VARCHAR(10)
);

CREATE TABLE Gate (
    gate_id INT PRIMARY KEY,
    gate_number VARCHAR(10),
    terminal VARCHAR(10),
    airport_id INT,
    FOREIGN KEY (airport_id) REFERENCES Airport(airport_id)
);

CREATE TABLE Aircraft (
    aircraft_id INT PRIMARY KEY,
    model VARCHAR(50),
    manufacturer VARCHAR(50),
    capacity INT
);

CREATE TABLE Airline (
    airline_id INT PRIMARY KEY,
    name VARCHAR(100),
    airline_code VARCHAR(10),
    country VARCHAR(50)
);

CREATE TABLE Flight (
    flight_id INT PRIMARY KEY,
    flight_number VARCHAR(10),
    departure_time DATETIME,
    arrival_time DATETIME,
    airport_id INT,
    gate_id INT,
    aircraft_id INT,
    airline_id INT,
    FOREIGN KEY (airport_id) REFERENCES Airport(airport_id),
    FOREIGN KEY (gate_id) REFERENCES Gate(gate_id),
    FOREIGN KEY (aircraft_id) REFERENCES Aircraft(aircraft_id),
    FOREIGN KEY (airline_id) REFERENCES Airline(airline_id)
);

INSERT INTO Airport VALUES
(1, 'JFK International', 'New York', 'USA', 'JFK'),
(2, 'LAX International', 'Los Angeles', 'USA', 'LAX'),
(3, 'O Hare International', 'Chicago', 'USA', 'ORD'),
(4, 'Heathrow', 'London', 'UK', 'LHR'),
(5, 'Charles de Gaulle', 'Paris', 'France', 'CDG'),
(6, 'Haneda', 'Tokyo', 'Japan', 'HND'),
(7, 'Dubai International', 'Dubai', 'UAE', 'DXB'),
(8, 'Frankfurt', 'Frankfurt', 'Germany', 'FRA'),
(9, 'Toronto Pearson', 'Toronto', 'Canada', 'YYZ'),
(10, 'Sydney Airport', 'Sydney', 'Australia', 'SYD');


INSERT INTO Gate VALUES
(1, 'A1', 'T1', 1),
(2, 'A2', 'T1', 1),
(3, 'B1', 'T2', 2),
(4, 'B2', 'T2', 2),
(5, 'C1', 'T3', 3),
(6, 'C2', 'T3', 3),
(7, 'D1', 'T4', 4),
(8, 'D2', 'T4', 4),
(9, 'E1', 'T5', 5),
(10, 'E2', 'T5', 5);


INSERT INTO Aircraft VALUES
(1, '737', 'Boeing', 160),
(2, '747', 'Boeing', 410),
(3, 'A320', 'Airbus', 180),
(4, 'A380', 'Airbus', 525),
(5, '787 Dreamliner', 'Boeing', 290),
(6, 'A350', 'Airbus', 325),
(7, 'CRJ900', 'Bombardier', 90),
(8, 'E175', 'Embraer', 88),
(9, 'MD-11', 'McDonnell Douglas', 285),
(10, 'Concorde', 'Aérospatiale', 100);


INSERT INTO Airline VALUES
(1, 'American Airlines', 'AA', 'USA'),
(2, 'Delta Airlines', 'DL', 'USA'),
(3, 'United Airlines', 'UA', 'USA'),
(4, 'British Airways', 'BA', 'UK'),
(5, 'Air France', 'AF', 'France'),
(6, 'Lufthansa', 'LH', 'Germany'),
(7, 'Emirates', 'EK', 'UAE'),
(8, 'Qantas', 'QF', 'Australia'),
(9, 'Air Canada', 'AC', 'Canada'),
(10, 'Japan Airlines', 'JL', 'Japan');


INSERT INTO Flight VALUES
(1, 'AA101', '2025-05-01 08:00', '2025-05-01 11:00', 1, 1, 1, 1),
(2, 'DL202', '2025-05-01 09:30', '2025-05-01 12:30', 2, 3, 3, 2),
(3, 'UA303', '2025-05-02 10:00', '2025-05-02 13:00', 3, 5, 5, 3),
(4, 'BA404', '2025-05-03 14:00', '2025-05-03 18:00', 4, 7, 2, 4),
(5, 'AF505', '2025-05-04 07:00', '2025-05-04 10:00', 5, 9, 6, 5),
(6, 'LH606', '2025-05-05 16:00', '2025-05-05 20:00', 8, 8, 4, 6),
(7, 'EK707', '2025-05-06 22:00', '2025-05-07 06:00', 7, 6, 4, 7),
(8, 'QF808', '2025-05-07 11:00', '2025-05-07 19:00', 10, 10, 6, 8),
(9, 'AC909', '2025-05-08 13:00', '2025-05-08 15:30', 9, 4, 7, 9),
(10, 'JL010', '2025-05-09 06:00', '2025-05-09 14:00', 6, 2, 3, 10);

