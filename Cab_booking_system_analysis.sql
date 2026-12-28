--Create Database
CREATE DATABASE cab_booking;

--Table Creation---------------------
--Customers Table
CREATE TABLE Customers (
 Customer_id INT PRIMARY KEY,
 Name VARCHAR(100),
 Email VARCHAR(100),
 Registration_date DATE
);


--Drivers Table
CREATE TABLE Drivers (
 Driver_id INT PRIMARY KEY,
 Name VARCHAR(100),
 Join_date DATE
);

--Cabs Table
CREATE TABLE Cabs (
 Cab_id INT PRIMARY KEY,
 Driver_id INT,
 Vehicle_type VARCHAR(20),
 Plate_number VARCHAR(20),
 FOREIGN KEY (Driver_id) REFERENCES Drivers(Driver_id)
);

--Bookings Table
CREATE TABLE Bookings (
 Booking_id INT PRIMARY KEY,
 Customer_id INT,
 Cab_id INT,
 Booking_date TIMESTAMP,
 Status VARCHAR(20),
 Pickup_location VARCHAR(100),
 Dropoff_location VARCHAR(100),
 FOREIGN KEY (Customer_id) REFERENCES Customers(Customer_id),
 FOREIGN KEY (Cab_id) REFERENCES Cabs(Cab_id)
);

--Trip  Details Table
CREATE TABLE Trip_details (
 Trip_id INT PRIMARY KEY,
 Booking_id INT,
 Start_time TIMESTAMP,
 End_time TIMESTAMP,
 Distance_km FLOAT,
 Fare FLOAT,
 FOREIGN KEY (Booking_id) REFERENCES Bookings(Booking_id)
);

--Feedback Table
CREATE TABLE Feedback (
 Feedback_id INT PRIMARY KEY,
 Booking_id INT,
 Rating FLOAT,
 FB_comments TEXT,
 Feedback_date DATE,
 FOREIGN KEY (Booking_id) REFERENCES Bookings(Booking_id)
);

--Insert data into table--------------
--Insert Customers-----------------------------------------------------
INSERT INTO Customers (Customer_id, Name, Email, Registration_date) VALUES
(1, 'Alice Johnson', 'alice@example.com', '2023-01-15'),
(2, 'Bob Smith', 'bob@example.com', '2023-02-20'),
(3, 'Charlie Brown', 'charlie@example.com', '2023-03-05'),
(4, 'Diana Prince', 'diana@example.com', '2023-04-10'),
(5, 'Emma Wilson', 'emma@example.com', '2024-01-10'),
(6, 'Oliver Brown', 'oliver@example.com', '2024-01-15'),
(7, 'Sophia Davis', 'sophia@example.com', '2024-02-01'),
(8, 'Liam Miller', 'liam@example.com', '2024-02-12'),
(9, 'Isabella Taylor', 'isabella@example.com', '2024-02-20'),
(10, 'Noah Anderson', 'noah@example.com', '2024-03-05'),
(11, 'Mia Thomas', 'mia@example.com', '2024-03-12'),
(12, 'Ethan Jackson', 'ethan@example.com', '2024-03-20'),
(13, 'Ava White', 'ava@example.com', '2024-04-02'),
(14, 'Lucas Harris', 'lucas@example.com', '2024-04-15'),
(15, 'Amelia Martin', 'amelia@example.com', '2024-04-22'),
(16, 'James Thompson', 'james@example.com', '2024-05-01'),
(17, 'Charlotte Garcia', 'charlotte@example.com', '2024-05-10'),
(18, 'Benjamin Martinez', 'benjamin@example.com', '2024-05-18'),
(19, 'Harper Robinson', 'harper@example.com', '2024-06-01'),
(20, 'Henry Clark', 'henry@example.com', '2024-06-12'),
(21, 'Evelyn Lewis', 'evelyn@example.com', '2024-06-20'),
(22, 'Alexander Lee', 'alex@example.com', '2024-07-01'),
(23, 'Abigail Walker', 'abigail@example.com', '2024-07-10'),
(24, 'Daniel Hall', 'daniel@example.com', '2024-07-22'),
(25, 'Ella Allen', 'ella@example.com', '2024-08-01'),
(26, 'Matthew Young', 'matthew@example.com', '2024-08-12'),
(27, 'Scarlett King', 'scarlett@example.com', '2024-08-20'),
(28, 'Jack Wright', 'jack@example.com', '2024-09-01'),
(29, 'Grace Scott', 'grace@example.com', '2024-09-12'),
(30, 'Samuel Green', 'samuel@example.com', '2024-09-20'),
(31, 'Chloe Baker', 'chloe@example.com', '2024-10-01'),
(32, 'David Adams', 'david@example.com', '2024-10-12'),
(33, 'Lily Nelson', 'lily@example.com', '2024-10-20'),
(34, 'Joseph Hill', 'joseph@example.com', '2024-11-01'),
(35, 'Zoe Campbell', 'zoe@example.com', '2024-11-12'),
(36, 'Michael Mitchell', 'michael@example.com', '2024-11-20');



--Insert Drivers:
INSERT INTO Drivers (Driver_id, Name, Join_date) VALUES
(101, 'John Driver', '2022-05-10'),
(102, 'Linda Miles', '2022-07-25'),
(103, 'Kevin Road', '2023-01-01'),
(104, 'Sandra Swift', '2022-11-11'),
(105, 'Michael Carter', '2023-02-10'),
(106, 'Robert Wilson', '2023-03-15'),
(107, 'David Miller', '2023-04-20'),
(108, 'James Anderson', '2023-05-12'),
(109, 'Daniel Thomas', '2023-06-18'),
(110, 'William Taylor', '2023-07-25'),
(111, 'Joseph Martin', '2023-08-10'),
(112, 'Thomas White', '2023-09-05'),
(113, 'Christopher Harris', '2023-10-14'),
(114, 'Matthew Lewis', '2023-11-20'),
(115, 'Anthony Walker', '2023-12-11'),
(116, 'Mark Hall', '2024-01-08'),
(117, 'Steven Allen', '2024-01-19'),
(118, 'Paul Young', '2024-02-05'),
(119, 'Andrew King', '2024-02-17'),
(120, 'Joshua Wright', '2024-03-01'),
(121, 'Ryan Scott', '2024-03-15'),
(122, 'Kevin Green', '2024-04-02'),
(123, 'Brian Adams', '2024-04-18'),
(124, 'George Baker', '2024-05-07'),
(125, 'Edward Nelson', '2024-05-21'),
(126, 'Ronald Hill', '2024-06-03'),
(127, 'Timothy Campbell', '2024-06-19'),
(128, 'Jason Mitchell', '2024-07-04'),
(129, 'Jeffrey Roberts', '2024-07-22'),
(130, 'Gary Turner', '2024-08-09'),
(131, 'Nicholas Phillips', '2024-08-25'),
(132, 'Eric Parker', '2024-09-11'),
(133, 'Jonathan Evans', '2024-09-28'),
(134, 'Stephen Edwards', '2024-10-12'),
(135, 'Larry Collins', '2024-10-29'),
(136, 'Justin Stewart', '2024-11-14'),
(137, 'Scott Morris', '2024-12-02'),
(138, 'Brandon Rogers', '2024-12-19'),
(139, 'Benjamin Reed', '2025-01-06'),
(140, 'Samuel Cook', '2025-01-23'),
(141, 'Patrick Morgan', '2025-02-10'),
(142, 'Alexander Bell', '2025-02-27'),
(143, 'Nathan Cooper', '2025-03-14'),
(144, 'Henry Bailey', '2025-04-01'),
(145, 'Charles Richardson', '2025-04-18'),
(146, 'Peter Cox', '2025-05-05'),
(147, 'Adam Howard', '2025-05-22'),
(148, 'Richard Ward', '2025-06-09');

--Insert Cabs:
INSERT INTO Cabs (Cab_id, Driver_id, Vehicle_type, Plate_number) VALUES
(1001,101,'Sedan','ABC1234'),
(1002,102,'SUV','XYZ5678'),
(1003,103,'Sedan','LMN8901'),
(1004,104,'SUV','PQR3456'),
(1005,105,'Sedan','MH01AB1005'),
(1006,106,'SUV','MH02CD1006'),
(1007,107,'Hatchback','MH03EF1007'),
(1008,108,'Sedan','MH04GH1008'),
(1009,109,'SUV','MH05IJ1009'),
(1010,110,'Hatchback','MH06KL1010'),
(1011,111,'Sedan','MH07MN1011'),
(1012,112,'SUV','MH08OP1012'),
(1013,113,'Hatchback','MH09QR1013'),
(1014,114,'Sedan','MH10ST1014'),
(1015,115,'SUV','MH11UV1015'),
(1016,116,'Hatchback','MH12WX1016'),
(1017,117,'Sedan','MH13YZ1017'),
(1018,118,'SUV','MH14AB1018'),
(1019,119,'Hatchback','MH15CD1019'),
(1020,120,'Sedan','MH16EF1020'),
(1021,121,'SUV','MH17GH1021'),
(1022,122,'Hatchback','MH18IJ1022'),
(1023,123,'Sedan','MH19KL1023'),
(1024,124,'SUV','MH20MN1024'),
(1025,125,'Hatchback','MH21OP1025'),
(1026,126,'Sedan','MH22QR1026'),
(1027,127,'SUV','MH23ST1027'),
(1028,128,'Hatchback','MH24UV1028'),
(1029,129,'Sedan','MH25WX1029'),
(1030,130,'SUV','MH26YZ1030'),
(1031,131,'Hatchback','MH27AB1031'),
(1032,132,'Sedan','MH28CD1032'),
(1033,133,'SUV','MH29EF1033'),
(1034,134,'Hatchback','MH30GH1034'),
(1035,135,'Sedan','MH31IJ1035'),
(1036,136,'SUV','MH32KL1036'),
(1037,137,'Hatchback','MH33MN1037'),
(1038,138,'Sedan','MH34OP1038'),
(1039,139,'SUV','MH35QR1039'),
(1040,140,'Hatchback','MH36ST1040'),
(1041,141,'Sedan','MH37UV1041'),
(1042,142,'SUV','MH38WX1042'),
(1043,143,'Hatchback','MH39YZ1043'),
(1044,144,'Sedan','MH40AB1044'),
(1045,145,'SUV','MH41CD1045'),
(1046,146,'Hatchback','MH42EF1046'),
(1047,147,'Sedan','MH43GH1047'),
(1048,148,'SUV','MH44IJ1048');



--Insert Bookings:
INSERT INTO Bookings (Booking_id, Customer_id, Cab_id, Booking_date,
Status, Pickup_location, Dropoff_location) VALUES
(201,1,1001,'2024-10-01 08:30:00','Completed','Downtown','Airport'),
(202,2,1002,'2024-10-02 09:00:00','Completed','Mall','University'),
(203,3,1003,'2024-10-03 10:15:00','Canceled','Station','Downtown'),
(204,4,1004,'2024-10-04 14:00:00','Completed','Suburbs','Downtown'),
(205,1,1002,'2024-10-05 18:45:00','Completed','Downtown','Airport'),
(206,2,1001,'2024-10-06 07:20:00','Canceled','University','Mall'),
(207,1,1001,'2025-01-01 08:00:00','Completed','Andheri','Airport'),
(208,2,1002,'2025-01-02 09:00:00','Completed','Bandra','Dadar'),
(209,3,1003,'2025-01-03 10:00:00','Completed','Thane','Powai'),
(210,4,1004,'2025-01-04 11:00:00','Completed','Kurla','Juhu'),
(211,5,1005,'2025-01-05 12:00:00','Completed','Borivali','Airport'),
(212,6,1006,'2025-01-06 13:00:00','Completed','Dadar','Thane'),
(213,7,1007,'2025-01-07 14:00:00','Completed','Powai','Bandra'),
(214,8,1008,'2025-01-08 15:00:00','Completed','Juhu','Kurla'),
(215,9,1009,'2025-01-09 08:30:00','Completed','Andheri','Navi Mumbai'),
(216,10,1010,'2025-01-10 09:30:00','Completed','Thane','Airport'),
(217,11,1011,'2025-01-11 10:30:00','Completed','Bandra','Marine Drive'),
(218,12,1012,'2025-01-12 11:30:00','Completed','Kurla','University'),
(219,13,1013,'2025-01-13 12:30:00','Completed','Dadar','Hospital'),
(220,14,1014,'2025-01-14 13:30:00','Completed','Powai','Mall'),
(221,15,1015,'2025-01-15 14:30:00','Completed','Juhu','Airport'),
(222,16,1016,'2025-01-16 15:30:00','Completed','Borivali','Thane'),
(223,17,1017,'2025-01-17 08:00:00','Completed','Andheri','Dadar'),
(224,18,1018,'2025-01-18 09:00:00','Completed','Bandra','Powai'),
(225,19,1019,'2025-01-19 10:00:00','Completed','Kurla','Airport'),
(226,20,1020,'2025-01-20 11:00:00','Completed','Thane','Juhu'),
(227,21,1021,'2025-01-21 12:00:00','Completed','Dadar','Navi Mumbai'),
(228,22,1022,'2025-01-22 13:00:00','Completed','Powai','Hospital'),
(229,23,1023,'2025-01-23 14:00:00','Completed','Juhu','Bandra'),
(230,24,1024,'2025-01-24 15:00:00','Completed','Borivali','Kurla'),
(231,25,1025,'2025-01-25 08:30:00','Completed','Andheri','Mall'),
(232,26,1026,'2025-01-26 09:30:00','Completed','Bandra','Airport'),
(233,27,1027,'2025-01-27 10:30:00','Completed','Dadar','Powai'),
(234,28,1028,'2025-01-28 11:30:00','Completed','Thane','University'),
(235,29,1029,'2025-01-29 12:30:00','Completed','Kurla','Marine Drive'),
(236,30,1030,'2025-01-30 13:30:00','Completed','Juhu','Hospital'),
(237,31,1031,'2025-01-31 14:30:00','Completed','Powai','Airport'),
(238,32,1032,'2025-02-01 15:30:00','Completed','Borivali','Dadar'),
(239,33,1033,'2025-02-02 08:00:00','Completed','Andheri','Thane'),
(240,34,1034,'2025-02-03 09:00:00','Completed','Bandra','Kurla'),
(241,35,1035,'2025-02-04 10:00:00','Completed','Dadar','Airport'),
(242,36,1036,'2025-02-05 11:00:00','Completed','Powai','Juhu'),
(243,1,1037,'2025-02-06 12:00:00','Completed','Thane','Mall'),
(244,2,1038,'2025-02-07 13:00:00','Completed','Kurla','Airport'),
(245,3,1039,'2025-02-08 14:00:00','Completed','Juhu','Dadar'),
(246,4,1040,'2025-02-09 15:00:00','Completed','Borivali','Powai'),
(247,5,1041,'2025-02-10 08:30:00','Completed','Andheri','Hospital'),
(248,6,1042,'2025-02-11 09:30:00','Completed','Bandra','University'),
(249,7,1043,'2025-02-12 10:30:00','Completed','Dadar','Airport'),
(250,8,1044,'2025-02-13 11:30:00','Completed','Thane','Marine Drive'),
(251,9,1045,'2025-02-14 12:30:00','Completed','Powai','Kurla'),
(252,10,1046,'2025-02-15 13:30:00','Completed','Juhu','Navi Mumbai'),
(253,11,1047,'2025-02-16 14:30:00','Completed','Borivali','Airport'),
(254,12,1048,'2025-02-17 15:30:00','Completed','Andheri','Bandra'),
(255,13,1001,'2025-02-18 08:00:00','Completed','Kurla','Dadar'),
(256,14,1002,'2025-02-19 09:00:00','Completed','Powai','Airport'),
(257,15,1003,'2025-02-20 10:00:00','Completed','Thane','Juhu'),
(258,16,1004,'2025-02-21 11:00:00','Completed','Bandra','Hospital'),
(259,17,1005,'2025-02-22 12:00:00','Completed','Dadar','Mall'),
(260,18,1006,'2025-02-23 13:00:00','Completed','Andheri','University'),
(261,19,1007,'2025-02-24 14:00:00','Completed','Juhu','Airport'),
(262,20,1008,'2025-02-25 15:00:00','Completed','Borivali','Powai'),
(263,21,1009,'2025-02-26 08:30:00','Completed','Kurla','Thane'),
(264,22,1010,'2025-02-27 09:30:00','Completed','Bandra','Marine Drive'),
(265,23,1011,'2025-02-28 10:30:00','Completed','Powai','Airport'),
(266,24,1012,'2025-03-01 11:30:00','Completed','Dadar','Navi Mumbai'),
(267,25,1013,'2025-03-02 12:30:00','Completed','Andheri','Hospital'),
(268,26,1014,'2025-03-03 13:30:00','Completed','Thane','Mall'),
(269,27,1015,'2025-03-04 14:30:00','Completed','Juhu','Bandra'),
(270,28,1016,'2025-03-05 15:30:00','Completed','Kurla','Airport'),
(271,29,1017,'2025-03-06 08:00:00','Completed','Borivali','Dadar'),
(272,30,1018,'2025-03-07 09:00:00','Completed','Powai','University'),
(273,31,1019,'2025-03-08 10:00:00','Completed','Bandra','Thane'),
(274,32,1020,'2025-03-09 11:00:00','Completed','Andheri','Juhu'),
(275,33,1021,'2025-03-10 12:00:00','Completed','Dadar','Airport'),
(276,34,1022,'2025-03-11 13:00:00','Completed','Thane','Kurla'),
(277,35,1023,'2025-03-12 14:00:00','Completed','Juhu','Powai'),
(278,36,1024,'2025-03-13 15:00:00','Completed','Bandra','Hospital'),
(279,1,1025,'2025-03-14 08:30:00','Completed','Andheri','Navi Mumbai'),
(280,2,1026,'2025-03-15 09:30:00','Completed','Kurla','Mall'),
(281,3,1027,'2025-03-16 10:30:00','Completed','Dadar','Airport'),
(282,4,1028,'2025-03-17 11:30:00','Completed','Powai','Thane'),
(283,5,1029,'2025-03-18 12:30:00','Completed','Borivali','Juhu'),
(284,6,1030,'2025-03-19 13:30:00','Completed','Bandra','University'),
(285,7,1031,'2025-03-20 14:30:00','Completed','Andheri','Airport'),
(286,8,1032,'2025-03-21 15:30:00','Completed','Thane','Dadar'),
(287,9,1033,'2025-03-22 08:00:00','Completed','Kurla','Marine Drive'),
(288,10,1034,'2025-03-23 09:00:00','Completed','Powai','Hospital'),
(289,11,1035,'2025-03-24 10:00:00','Completed','Juhu','Airport'),
(290,12,1036,'2025-03-25 11:00:00','Completed','Dadar','Bandra'),
(291,13,1037,'2025-03-26 12:00:00','Completed','Borivali','Kurla'),
(292,14,1038,'2025-03-27 13:00:00','Completed','Andheri','Thane'),
(293,15,1039,'2025-03-28 14:00:00','Canceled','Bandra','Airport'),
(294,16,1040,'2025-03-29 15:00:00','Canceled','Dadar','Powai'),
(295,17,1041,'2025-03-30 08:00:00','Canceled','Thane','Juhu'),
(296,18,1042,'2025-03-31 09:00:00','Canceled','Kurla','Airport'),
(297,19,1043,'2025-04-01 10:00:00','Canceled','Powai','Dadar'),
(298,20,1044,'2025-04-02 11:00:00','Canceled','Andheri','Mall'),
(299,21,1045,'2025-04-03 12:00:00','Canceled','Borivali','Airport'),
(300,22,1046,'2025-04-04 13:00:00','Canceled','Juhu','Thane'),
(301,23,1047,'2025-04-05 14:00:00','Canceled','Bandra','Kurla'),
(302,24,1048,'2025-04-06 15:00:00','Canceled','Dadar','Hospital'),
(303,25,1001,'2025-04-07 08:00:00','Canceled','Powai','Airport'),
(304,26,1002,'2025-04-08 09:00:00','Canceled','Thane','Bandra'),
(305,27,1003,'2025-04-09 10:00:00','Canceled','Andheri','Juhu'),
(306,28,1004,'2025-04-10 11:00:00','Canceled','Kurla','Dadar'),
(307,29,1005,'2025-04-11 12:00:00','Canceled','Borivali','Airport'),
(308,30,1006,'2025-04-12 13:00:00','Canceled','Juhu','Powai'),
(309,31,1007,'2025-04-13 14:00:00','Canceled','Bandra','Thane'),
(310,32,1008,'2025-04-14 15:00:00','Canceled','Dadar','Airport'),
(311,33,1009,'2025-04-15 08:00:00','Canceled','Andheri','Kurla'),
(312,34,1010,'2025-04-16 09:00:00','Canceled','Powai','Mall'),
(313,35,1011,'2025-04-17 10:00:00','Canceled','Thane','Airport'),
(314,36,1012,'2025-04-18 11:00:00','Canceled','Juhu','Navi Mumbai'),
(315,1,1013,'2025-04-19 12:00:00','Canceled','Borivali','Dadar'),
(316,2,1014,'2025-04-20 13:00:00','Canceled','Bandra','Hospital'),
(317,3,1015,'2025-04-21 14:00:00','Canceled','Kurla','Airport'),
(318,4,1016,'2025-04-22 15:00:00','Canceled','Andheri','Powai'),
(319,5,1017,'2025-04-23 08:00:00','Canceled','Dadar','Thane'),
(320,6,1018,'2025-04-24 09:00:00','Canceled','Juhu','Bandra');


--Insert Trip Details:
INSERT INTO Trip_details (Trip_id, Booking_id, Start_time, End_time,
Distance_km, Fare) VALUES
(301, 201,'2024-10-01 08:45:00','2024-10-01 09:20:00',18.5,250.00),
(302, 202,'2024-10-02 09:10:00','2024-10-02 09:40:00',12.0,180.00),
(303, 204,'2024-10-04 14:10:00','2024-10-04 14:40:00',10.0,150.00),
(304, 205,'2024-10-05 18:50:00','2024-10-05 19:30:00',20.0,270.00),
(305,207,'2025-01-01 08:10:00','2025-01-01 08:40:00',12.5,180.00),
(306,208,'2025-01-02 09:10:00','2025-01-02 09:45:00',15.0,220.00),
(307,209,'2025-01-03 10:10:00','2025-01-03 10:35:00',8.5,140.00),
(308,210,'2025-01-04 11:10:00','2025-01-04 11:50:00',18.0,260.00),
(309,211,'2025-01-05 12:10:00','2025-01-05 12:55:00',22.0,310.00),
(310,212,'2025-01-06 13:10:00','2025-01-06 13:40:00',10.0,160.00),
(311,213,'2025-01-07 14:10:00','2025-01-07 14:50:00',17.5,250.00),
(312,214,'2025-01-08 15:10:00','2025-01-08 15:35:00',7.0,120.00),
(313,215,'2025-01-09 08:40:00','2025-01-09 09:20:00',19.0,280.00),
(314,216,'2025-01-10 09:40:00','2025-01-10 10:10:00',11.0,170.00),
(315,217,'2025-01-11 10:40:00','2025-01-11 11:25:00',23.0,330.00),
(316,218,'2025-01-12 11:40:00','2025-01-12 12:10:00',9.5,150.00),
(317,219,'2025-01-13 12:40:00','2025-01-13 13:20:00',16.0,240.00),
(318,220,'2025-01-14 13:40:00','2025-01-14 14:10:00',10.5,165.00),
(319,221,'2025-01-15 14:40:00','2025-01-15 15:25:00',21.0,300.00),
(320,222,'2025-01-16 15:40:00','2025-01-16 16:10:00',12.0,180.00),
(321,223,'2025-01-17 08:10:00','2025-01-17 08:45:00',14.0,210.00),
(322,224,'2025-01-18 09:10:00','2025-01-18 09:50:00',18.5,270.00),
(323,225,'2025-01-19 10:10:00','2025-01-19 10:40:00',11.5,175.00),
(324,226,'2025-01-20 11:10:00','2025-01-20 11:55:00',24.0,340.00),
(325,227,'2025-01-21 12:10:00','2025-01-21 12:45:00',15.5,225.00),
(326,228,'2025-01-22 13:10:00','2025-01-22 13:40:00',9.0,145.00),
(327,229,'2025-01-23 14:10:00','2025-01-23 14:50:00',18.0,260.00),
(328,230,'2025-01-24 15:10:00','2025-01-24 15:40:00',10.0,160.00),
(329,231,'2025-01-25 08:40:00','2025-01-25 09:20:00',20.0,290.00),
(330,232,'2025-01-26 09:40:00','2025-01-26 10:15:00',14.5,215.00),
(331,233,'2025-01-27 10:40:00','2025-01-27 11:10:00',10.5,165.00),
(332,234,'2025-01-28 11:40:00','2025-01-28 12:25:00',22.0,315.00),
(333,235,'2025-01-29 12:40:00','2025-01-29 13:15:00',15.0,220.00),
(334,236,'2025-01-30 13:40:00','2025-01-30 14:10:00',9.5,150.00),
(335,237,'2025-01-31 14:40:00','2025-01-31 15:20:00',19.0,275.00),
(336,238,'2025-02-01 15:40:00','2025-02-01 16:10:00',11.0,170.00),
(337,239,'2025-02-02 08:10:00','2025-02-02 08:50:00',18.0,260.00),
(338,240,'2025-02-03 09:10:00','2025-02-03 09:40:00',10.0,160.00),
(339,241,'2025-02-04 10:10:00','2025-02-04 10:50:00',20.0,290.00),
(340,242,'2025-02-05 11:10:00','2025-02-05 11:40:00',12.0,180.00),
(341,243,'2025-02-06 12:10:00','2025-02-06 12:55:00',23.0,330.00),
(342,244,'2025-02-07 13:10:00','2025-02-07 13:40:00',10.5,165.00),
(343,245,'2025-02-08 14:10:00','2025-02-08 14:50:00',18.5,270.00),
(344,246,'2025-02-09 15:10:00','2025-02-09 15:40:00',11.0,170.00),
(345,247,'2025-02-10 08:40:00','2025-02-10 09:20:00',19.5,285.00),
(346,248,'2025-02-11 09:40:00','2025-02-11 10:10:00',10.0,160.00),
(347,249,'2025-02-12 10:40:00','2025-02-12 11:20:00',18.0,260.00),
(348,250,'2025-02-13 11:40:00','2025-02-13 12:15:00',14.0,210.00),
(349,251,'2025-02-14 12:40:00','2025-02-14 13:10:00',9.0,145.00),
(350,252,'2025-02-15 13:40:00','2025-02-15 14:20:00',20.0,290.00),
(351,253,'2025-02-16 14:40:00','2025-02-16 15:10:00',11.5,175.00),
(352,254,'2025-02-17 15:40:00','2025-02-17 16:20:00',18.0,260.00),
(353,255,'2025-02-18 08:10:00','2025-02-18 08:45:00',15.0,220.00),
(354,256,'2025-02-19 09:10:00','2025-02-19 09:40:00',10.0,160.00),
(355,257,'2025-02-20 10:10:00','2025-02-20 10:50:00',19.0,275.00),
(356,258,'2025-02-21 11:10:00','2025-02-21 11:40:00',12.0,180.00),
(357,259,'2025-02-22 12:10:00','2025-02-22 12:50:00',18.5,270.00),
(358,260,'2025-02-23 13:10:00','2025-02-23 13:40:00',10.5,165.00),
(359,261,'2025-02-24 14:10:00','2025-02-24 14:50:00',20.0,290.00),
(360,262,'2025-02-25 15:10:00','2025-02-25 15:40:00',11.0,170.00),
(361,263,'2025-02-26 08:40:00','2025-02-26 09:20:00',18.0,260.00),
(362,264,'2025-02-27 09:40:00','2025-02-27 10:10:00',10.0,160.00),
(363,265,'2025-02-28 10:40:00','2025-02-28 11:20:00',19.5,285.00),
(364,266,'2025-03-01 11:40:00','2025-03-01 12:15:00',14.0,210.00),
(365,267,'2025-03-02 12:40:00','2025-03-02 13:10:00',9.5,150.00),
(366,268,'2025-03-03 13:40:00','2025-03-03 14:20:00',20.0,290.00),
(367,269,'2025-03-04 14:40:00','2025-03-04 15:10:00',11.0,170.00),
(368,270,'2025-03-05 15:40:00','2025-03-05 16:20:00',18.0,260.00),
(369,271,'2025-03-06 08:10:00','2025-03-06 08:45:00',15.0,220.00),
(370,272,'2025-03-07 09:10:00','2025-03-07 09:40:00',10.0,160.00),
(371,273,'2025-03-08 10:10:00','2025-03-08 10:50:00',19.0,275.00),
(372,274,'2025-03-09 11:10:00','2025-03-09 11:40:00',12.0,180.00),
(373,275,'2025-03-10 12:10:00','2025-03-10 12:50:00',18.5,270.00),
(374,276,'2025-03-11 13:10:00','2025-03-11 13:40:00',10.5,165.00),
(375,277,'2025-03-12 14:10:00','2025-03-12 14:50:00',20.0,290.00),
(376,278,'2025-03-13 15:10:00','2025-03-13 15:40:00',11.0,170.00),
(377,279,'2025-03-14 08:40:00','2025-03-14 09:20:00',18.0,260.00),
(378,280,'2025-03-15 09:40:00','2025-03-15 10:10:00',10.0,160.00),
(379,281,'2025-03-16 10:40:00','2025-03-16 11:20:00',19.5,285.00),
(380,282,'2025-03-17 11:40:00','2025-03-17 12:15:00',14.0,210.00),
(381,283,'2025-03-18 12:40:00','2025-03-18 13:10:00',9.5,150.00),
(382,284,'2025-03-19 13:40:00','2025-03-19 14:20:00',20.0,290.00),
(383,285,'2025-03-20 14:40:00','2025-03-20 15:10:00',11.0,170.00),
(384,286,'2025-03-21 15:40:00','2025-03-21 16:20:00',18.0,260.00),
(385,287,'2025-03-22 08:10:00','2025-03-22 08:45:00',15.0,220.00),
(386,288,'2025-03-23 09:10:00','2025-03-23 09:40:00',10.0,160.00),
(387,289,'2025-03-24 10:10:00','2025-03-24 10:50:00',19.0,275.00),
(388,290,'2025-03-25 11:10:00','2025-03-25 11:40:00',12.0,180.00),
(389,291,'2025-03-26 12:10:00','2025-03-26 12:50:00',18.5,270.00),
(390,292,'2025-03-27 13:10:00','2025-03-27 13:40:00',10.5,165.00);



--Insert Feedback:
INSERT INTO Feedback (Feedback_id, Booking_id, Rating, Fb_comments,
Feedback_date) VALUES
(401, 201, 4.5, 'Smooth ride', '2024-10-01'),
(402, 202, 3.0, 'Driver was late', '2024-10-02'),
(403, 204, 5.0, 'Excellent service', '2024-10-04'),
(404, 205, 2.5, 'Cab was not clean', '2024-10-05'),
(405,207,5.0,'Excellent ride','2025-01-01'),
(406,208,4.5,'Smooth and comfortable ride','2025-01-02'),
(407,209,4.0,'Good driving experience','2025-01-03'),
(408,210,3.5,'Average service','2025-01-04'),
(409,211,5.0,'Very professional driver','2025-01-05'),
(410,212,4.0,'Clean and comfortable cab','2025-01-06'),
(411,213,3.0,'Driver arrived late','2025-01-07'),
(412,214,4.5,'Good overall experience','2025-01-08'),
(413,215,5.0,'Excellent service','2025-01-09'),
(414,216,2.5,'Cab was not clean','2025-01-10'),
(415,217,4.0,'Friendly driver','2025-01-11'),
(416,218,3.5,'Average ride','2025-01-12'),
(417,219,5.0,'Very smooth journey','2025-01-13'),
(418,220,4.5,'Good service','2025-01-14'),
(419,221,3.0,'Long waiting time','2025-01-15'),
(420,222,4.0,'Comfortable journey','2025-01-16'),
(421,223,5.0,'Excellent driving','2025-01-17'),
(422,224,4.5,'Clean cab','2025-01-18'),
(423,225,3.5,'Service was satisfactory','2025-01-19'),
(424,226,2.0,'Driver was late','2025-01-20'),
(425,227,5.0,'Great experience','2025-01-21'),
(426,228,4.0,'Good ride','2025-01-22'),
(427,229,4.5,'Polite driver','2025-01-23'),
(428,230,3.0,'Average experience','2025-01-24'),
(429,231,5.0,'Excellent service','2025-01-25'),
(430,232,4.0,'Comfortable ride','2025-01-26'),
(431,233,3.5,'Good but delayed','2025-01-27'),
(432,234,4.5,'Smooth journey','2025-01-28'),
(433,235,5.0,'Very good service','2025-01-29'),
(434,236,2.5,'Cab cleanliness needs improvement','2025-01-30'),
(435,237,4.0,'Nice experience','2025-01-31'),
(436,238,3.5,'Average service','2025-02-01'),
(437,239,5.0,'Excellent driver','2025-02-02'),
(438,240,4.5,'Very comfortable','2025-02-03'),
(439,241,3.0,'Driver arrived late','2025-02-04'),
(440,242,4.0,'Good overall service','2025-02-05'),
(441,243,5.0,'Outstanding experience','2025-02-06'),
(442,244,4.5,'Clean and safe ride','2025-02-07'),
(443,245,3.5,'Satisfactory journey','2025-02-08'),
(444,246,2.5,'Poor communication','2025-02-09'),
(445,247,5.0,'Excellent ride','2025-02-10'),
(446,248,4.0,'Friendly driver','2025-02-11'),
(447,249,4.5,'Good experience','2025-02-12'),
(448,250,3.0,'Average service','2025-02-13'),
(449,251,5.0,'Very professional','2025-02-14'),
(450,252,4.0,'Comfortable journey','2025-02-15'),
(451,253,3.5,'Good ride','2025-02-16'),
(452,254,4.5,'Smooth and safe','2025-02-17'),
(453,255,5.0,'Excellent service','2025-02-18'),
(454,256,2.5,'Cab was not clean','2025-02-19'),
(455,257,4.0,'Good driving','2025-02-20'),
(456,258,3.5,'Average experience','2025-02-21'),
(457,259,5.0,'Great journey','2025-02-22'),
(458,260,4.5,'Very comfortable ride','2025-02-23'),
(459,261,3.0,'Long waiting time','2025-02-24'),
(460,262,4.0,'Nice service','2025-02-25'),
(461,263,5.0,'Excellent driver','2025-02-26'),
(462,264,4.5,'Clean cab','2025-02-27'),
(463,265,3.5,'Satisfactory ride','2025-02-28'),
(464,266,2.0,'Poor service','2025-03-01'),
(465,267,5.0,'Very good experience','2025-03-02'),
(466,268,4.0,'Good journey','2025-03-03'),
(467,269,4.5,'Professional driver','2025-03-04'),
(468,270,3.0,'Average ride','2025-03-05'),
(469,271,5.0,'Excellent service','2025-03-06'),
(470,272,4.0,'Comfortable ride','2025-03-07'),
(471,273,3.5,'Good but delayed','2025-03-08'),
(472,274,4.5,'Smooth journey','2025-03-09'),
(473,275,5.0,'Great experience','2025-03-10'),
(474,276,2.5,'Driver was late','2025-03-11'),
(475,277,4.0,'Nice ride','2025-03-12'),
(476,278,3.5,'Average service','2025-03-13'),
(477,279,5.0,'Excellent driver','2025-03-14'),
(478,280,4.5,'Very clean cab','2025-03-15'),
(479,281,3.0,'Waiting time was high','2025-03-16'),
(480,282,4.0,'Good experience','2025-03-17'),
(481,283,5.0,'Excellent ride','2025-03-18'),
(482,284,4.5,'Comfortable journey','2025-03-19'),
(483,285,3.5,'Satisfactory service','2025-03-20'),
(484,286,2.5,'Cab cleanliness issue','2025-03-21'),
(485,287,5.0,'Very professional driver','2025-03-22'),
(486,288,4.0,'Good overall experience','2025-03-23'),
(487,289,4.5,'Smooth ride','2025-03-24'),
(488,290,3.0,'Average service','2025-03-25'),
(489,291,5.0,'Excellent journey','2025-03-26'),
(490,292,4.0,'Good service','2025-03-27');
-----------------------------------------------------------------
--To correct the drivers join date used below query 
UPDATE Drivers AS d
SET Join_date = x.first_booking - 7
FROM (
    SELECT c.Driver_id, MIN(b.Booking_date)::date AS first_booking
    FROM Cabs c JOIN Bookings b ON c.Cab_id = b.Cab_id
    GROUP BY c.Driver_id
) x
WHERE d.Driver_id = x.Driver_id AND d.Join_date > x.first_booking;
---------------------------------------------------------------------
SELECT 'Customers' AS Table_Name, COUNT(*) AS Total FROM Customers
UNION ALL
SELECT 'Drivers', COUNT(*) FROM Drivers
UNION ALL
SELECT 'Cabs', COUNT(*) FROM Cabs
UNION ALL
SELECT 'Bookings', COUNT(*) FROM Bookings
UNION ALL
SELECT 'Trip_details', COUNT(*) FROM Trip_details
UNION ALL
SELECT 'Feedback', COUNT(*) FROM Feedback;
---------------------------------------------------------------------
SELECT Status, COUNT(*)
FROM Bookings
GROUP BY Status;
---------------------------------------------------------------------
--Queries to answer the business related question
--1. Customer and Booking Analysis
SELECT c.Customer_id, c.Name, COUNT(*) AS Completed_Bookings
FROM Customers as c
JOIN Bookings as b 
ON c.Customer_id = b.Customer_id
WHERE b.Status = 'Completed'
GROUP BY c.Customer_id, c.Name
ORDER BY Completed_Bookings DESC;
--Insight: Helps identify loyal, engaged customers who complete bookings regularly.

--2. Customers with More Than 30% Cancellations
SELECT Customer_id,
SUM(CASE WHEN Status = 'Canceled' THEN 1 ELSE 0 END) AS
Cancelled,
COUNT(*) AS Total,
ROUND(100.0 * SUM(CASE WHEN Status = 'Canceled' THEN 1 ELSE 0
END) / COUNT(*), 2) AS Cancellation_Rate
FROM Bookings
GROUP BY Customer_id
HAVING 100.0 * SUM(CASE WHEN Status = 'Canceled' THEN 1 ELSE 0 END) / COUNT(*) > 30;
--Insight: Identifies customers with a high cancellation rate. These might be users with
--erratic plans or bad app experience.

--3. Busiest Day of the Week
SELECT EXTRACT(ISODOW FROM Booking_date) AS DayOfWeek, COUNT(*) AS Total_Bookings
FROM Bookings
GROUP BY EXTRACT(ISODOW FROM Booking_date)
ORDER BY Total_Bookings DESC;
--Insight: Reveals demand trends for resource and marketing planning.

--4. Drivers with Average Rating < 3 in Last 3 Months
SELECT d.Driver_id,d.Name,ROUND(AVG(f.Rating)::NUMERIC, 2) AS Avg_Rating
FROM Drivers AS d
JOIN Cabs AS c
ON d.Driver_id = c.Driver_id
JOIN Bookings AS b
ON c.Cab_id = b.Cab_id
JOIN Feedback AS f
ON b.Booking_id = f.Booking_id
WHERE f.Rating IS NOT NULL
AND f.Feedback_date >= (
SELECT MAX(Feedback_date) - INTERVAL '3 months' FROM Feedback)
GROUP BY d.Driver_id, d.Name
HAVING AVG(f.Rating) < 3.0
ORDER BY Avg_Rating;
--Insight: Spot underperforming drivers who might need training or action.

--5. Top 5 Drivers by Total Distance Covered
SELECT d.Driver_id,d.Name,ROUND(SUM(t.Distance_km)::NUMERIC, 2) AS Total_Distance
FROM Drivers AS d
JOIN Cabs AS c
ON d.Driver_id = c.Driver_id
JOIN Bookings AS b
ON c.Cab_id = b.Cab_id
JOIN Trip_details AS t
ON b.Booking_id = t.Booking_id
GROUP BY d.Driver_id, d.Name
ORDER BY Total_Distance DESC
LIMIT 5;
--Insight: Identify highly active drivers and reward them.

--6. Drivers with High Cancellation Rate (>25%)
SELECT d.Driver_id,d.Name,
ROUND(100.0 * SUM(CASE WHEN b.Status = 'Canceled' THEN 1 ELSE 0 END) / COUNT(*), 2) AS Cancellation_Rate
FROM Drivers AS d
JOIN Cabs AS c
ON d.Driver_id = c.Driver_id
JOIN Bookings AS b
ON c.Cab_id = b.Cab_id
GROUP BY d.Driver_id, d.Name
HAVING 100.0 * SUM(CASE WHEN b.Status = 'Canceled' THEN 1 ELSE 0 END) / COUNT(*) > 25;

--Insight: Recognize driver behavior issues early and improve service.

--7. Monthly Revenue in the Last 6 Months
SELECT TO_CHAR(t.End_time, 'YYYY-MM') AS Month,
SUM(t.Fare) AS Revenue
FROM Trip_details AS t
JOIN Bookings AS b
ON t.Booking_id = b.Booking_id
WHERE b.Status = 'Completed'
AND t.End_time >= (SELECT MAX(End_time) - INTERVAL '6 months'
FROM Trip_details)
GROUP BY TO_CHAR(t.End_time, 'YYYY-MM')
ORDER BY Month;
--Insight: Observe monthly income trends for financial forecasting.

--8. Top 3 Routes by Booking Volume
SELECT Pickup_location,Dropoff_location,
COUNT(Booking_id) AS Total_Bookings
FROM Bookings
GROUP BY Pickup_location, Dropoff_location
ORDER BY Total_Bookings DESC
LIMIT 3;
--Insight: Popular routes help optimize pricing and fleet assignment.

--9. Driver Ratings vs Earnings
SELECT d.Driver_id, AVG(f.Rating) AS Avg_rating, COUNT(*) AS
Total_trips, SUM(t.Fare) AS Total_earnings
FROM Drivers AS d
JOIN Cabs AS c 
ON d.driver_id = c.driver_id
JOIN Bookings AS b 
ON c.cab_id = b.cab_id
JOIN Feedback AS f 
ON b.booking_id = f.booking_id
JOIN Trip_details AS t 
ON b.booking_id = t.booking_id
GROUP BY d.driver_id
ORDER BY Avg_rating DESC;
--Insight: Analyze the relationship between earnings and customer satisfaction.

--10. Average Wait Time Per Pickup Location
UPDATE Trip_details AS t
SET Start_time = b.Booking_date + (5 + b.Booking_id % 16) * INTERVAL '1 minute',
    End_time = t.End_time + (b.Booking_date + (5 + b.Booking_id % 16) * INTERVAL '1 minute' - t.Start_time)
FROM Bookings AS b
WHERE t.Booking_id = b.Booking_id;

SELECT b.Pickup_location,
ROUND(AVG(EXTRACT(EPOCH FROM (t.Start_time - b.Booking_date)) / 60)::NUMERIC,2) AS Avg_wait_time_mins
FROM Bookings AS b
JOIN Trip_details AS t
ON b.Booking_id = t.Booking_id
WHERE b.Status = 'Completed'
GROUP BY b.Pickup_location
ORDER BY Avg_wait_time_mins DESC;
--Insight: Suburbs has the highest average wait (17 min), Bandra the lowest (9.91 min).

--11. Common Cancellation Reasons
ALTER TABLE Bookings
ADD COLUMN Cancellation_Reason VARCHAR(200);

UPDATE Bookings
SET Cancellation_Reason = CASE
    WHEN Booking_id IN (293,301,305,310,313,317,319,320) THEN 'Long waiting time'
    WHEN Booking_id IN (203,296,303,309,312,316,318) THEN 'Customer changed plans'
    WHEN Booking_id IN (206,295,299,307,315) THEN 'Driver unavailable'
    WHEN Booking_id IN (294,300,306,314) THEN 'Wrong location entered'
    WHEN Booking_id IN (298,302,311) THEN 'Payment or fare issue'
    ELSE 'Other'
END
WHERE Status = 'Canceled';

SELECT Cancellation_Reason,
       COUNT(*) AS Total_Cancellations,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS Percentage
FROM Bookings
WHERE Status = 'Canceled'
GROUP BY Cancellation_Reason
ORDER BY Total_Cancellations DESC;
--Insight: Long waiting time is the top cancellation reason (8 of 30, 26.67%).

--12. Revenue by Trip Type (Short vs Long)
SELECT
CASE
WHEN Distance_km < 10 THEN 'Short'
ELSE 'Long'
END AS Trip_Type,
COUNT(*) AS Num_Trips,
SUM(Fare) AS Total_Revenue
FROM Trip_details
GROUP BY
CASE
WHEN Distance_km < 10 THEN 'Short'
ELSE 'Long'
END
ORDER BY Total_Revenue DESC;
--Insight: Compare how much short and long trips contribute to business.


--13. Sedan vs SUV Revenue Comparison
SELECT c.Vehicle_type, SUM(t.Fare) AS Revenue
FROM Cabs AS c
JOIN Bookings AS b 
ON c.cab_id = b.cab_id
JOIN Trip_details AS t 
ON b.booking_id = t.booking_id
WHERE b.Status = 'Completed'
GROUP BY c.Vehicle_type;
--Insight: Optimize fleet planning based on vehicle profitability.

--14. Customer Churn Identification
WITH Latest_date AS ( SELECT MAX(Booking_date)::DATE AS Max_Date FROM Bookings)
SELECT c.Customer_id,c.Name,
MAX(b.Booking_date)::DATE AS Last_Booking_Date,ld.Max_Date - MAX(b.Booking_date)::DATE AS Days_Since_Last_Booking,
CASE
WHEN MAX(b.Booking_date) IS NULL THEN 'Inactive'
WHEN MAX(b.Booking_date)::DATE < ld.Max_Date - 90 THEN 'Potential Churn' ELSE 'Active' END AS Customer_Status
FROM Customers c
CROSS JOIN Latest_date AS ld
LEFT JOIN Bookings AS b
ON c.Customer_id = b.Customer_id
GROUP BY c.Customer_id, c.Name, ld.Max_Date
ORDER BY Days_Since_Last_Booking DESC NULLS FIRST;
--Insight: Identify at-risk customers for re-engagement campaigns.

--15. Weekend vs Weekday Performance
SELECT
    CASE WHEN EXTRACT(ISODOW FROM b.Booking_date) IN (6,7)
         THEN 'Weekend' ELSE 'Weekday' END AS Day_Type,
    COUNT(*) AS Total_Bookings,
    SUM(t.Fare) AS Total_Revenue,
    ROUND(COUNT(*)::NUMERIC / COUNT(DISTINCT EXTRACT(ISODOW FROM b.Booking_date)), 2) AS Avg_Bookings_Per_Day,
    ROUND(SUM(t.Fare)::NUMERIC / COUNT(DISTINCT EXTRACT(ISODOW FROM b.Booking_date)), 2) AS Avg_Revenue_Per_Day
FROM Bookings AS b
JOIN Trip_details AS t ON b.Booking_id = t.Booking_id
WHERE b.Status = 'Completed'
GROUP BY 1
ORDER BY Avg_Revenue_Per_Day DESC;
--Insight: Per day, weekend (2,840) and weekday (2,824) revenue are almost equal.

--1. Booking Status Validation
ALTER TABLE Bookings
ADD CONSTRAINT chk_booking_status
CHECK (Status IN ('Completed', 'Canceled'));

--2. Feedback Rating Validation
ALTER TABLE Feedback
ADD CONSTRAINT chk_rating
CHECK (Rating BETWEEN 1 AND 5);

--3. Trip Values Validation
ALTER TABLE Trip_details
ADD CONSTRAINT chk_positive_trip_values
CHECK (Distance_km > 0 AND Fare >= 0);

--4. One Trip Per Booking
ALTER TABLE Trip_details
ADD CONSTRAINT uq_trip_booking
UNIQUE (Booking_id);

--5. One Feedback Per Booking
ALTER TABLE Feedback
ADD CONSTRAINT uq_feedback_booking
UNIQUE (Booking_id);

--Final 5 Step to check data accuracy and duplicates
--Step 1: Check all constraints
SELECT
    conname AS Constraint_Name,
    contype AS Constraint_Type
FROM pg_constraint
WHERE conrelid IN (
    'customers'::regclass,
    'drivers'::regclass,
    'cabs'::regclass,
    'bookings'::regclass,
    'trip_details'::regclass,
    'feedback'::regclass
)
ORDER BY conrelid::regclass::text, conname;

--Step 2: Check data quality
--Duplicate booking IDs
SELECT Booking_id, COUNT(*) 
FROM Bookings
GROUP BY Booking_id
HAVING COUNT(*) > 1;

--Missing trip records for completed bookings
SELECT b.Booking_id
FROM Bookings b
LEFT JOIN Trip_details t
ON b.Booking_id = t.Booking_id
WHERE b.Status = 'Completed'
AND t.Booking_id IS NULL;

--Canceled bookings having trip records
SELECT b.Booking_id
FROM Bookings b
JOIN Trip_details t
ON b.Booking_id = t.Booking_id
WHERE b.Status = 'Canceled';

--Step 3: Add indexes
CREATE INDEX idx_bookings_customer
ON Bookings(Customer_id);

CREATE INDEX idx_bookings_cab
ON Bookings(Cab_id);

CREATE INDEX idx_bookings_date
ON Bookings(Booking_date);

--Step 4: Create a business summary view
CREATE VIEW Cab_Business_Summary AS
SELECT
COUNT(DISTINCT b.Booking_id) AS Total_Bookings,
COUNT(DISTINCT CASE WHEN b.Status = 'Completed' THEN b.Booking_id END) AS Completed_Bookings,
COUNT(DISTINCT CASE WHEN b.Status = 'Canceled' THEN b.Booking_id END) AS Canceled_Bookings,
COALESCE(SUM(t.Fare), 0) AS Total_Revenue, ROUND(AVG(f.Rating)::NUMERIC, 2) AS Average_Rating
FROM Bookings AS b
LEFT JOIN Trip_details AS t
ON b.Booking_id = t.Booking_id
LEFT JOIN Feedback AS f
ON b.Booking_id = f.Booking_id;

SELECT * FROM Cab_Business_Summary;

-- Conclusion
--This project demonstrated the power of SQL in transforming cab booking operations data into actionable business insights. 
--From customer behavior and driver performance to revenue trends and operational efficiency,
--each query revealed patterns that help optimize services, improve user satisfaction, and guide data-driven decision-making.
--Well-structured SQL logic can empower strategic planning and improve real-world business outcomes.