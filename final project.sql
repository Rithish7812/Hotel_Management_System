 -- HOTEL BOOKING SYSTEM  PROJECT 
create database hotel;
use hotel;
create table customers(customer_id int primary key, first_name varchar(100),last_name varchar(100),email varchar (100), phone bigint,address varchar(100),city varchar(100),country varchar(100));
create table rooms (room_id int primary key ,room_number int ,room_type varchar(100),capacity int,price_per_night int,status enum('available','booked'),floor_number int,description varchar(100));
create table reservation (reservation_id int primary key,customer_id int,room_id int, check_in_date date ,check_out_date date,total_amount int,status enum ('confirmed','cancelled'),booking_date date);
create table payments (payment_id int primary key, reservation_id int,payment_date date,amount int,payment_method enum('card','cash','upi'),transaction_id int,status enum('success','fail'),remarks varchar(100));
create table employees (employee_id varchar(100) primary key,first_name varchar(100),last_name varchar (100),role enum('manager','receptionist','housekeeping'),email varchar(100),phone int,hire_date date ,salary int);
create table services (service_id int primary key, service enum ('spa','laundry','food delivery') ,description varchar(100),price int,availability enum ('yes','no'), duration varchar(100),service_type varchar(100),remarks varchar(100));
create table Service_Bookings(service_booking_id int primary key,reservation_id int,service_id int,booking_date date ,quantity varchar(100),total_cost int,status varchar(100),remarks varchar(100));
create table Room_Service(service_id int primary key,room_id int,service_type enum ('Cleaning', 'Food Delivery'),request_date date,completion_date date,status varchar(100),employee_id int,remarks varchar(100));
create table Suppliers(supplier_id int primary key,supplier_name varchar(100),contact_name varchar(100),phone int,email varchar(100),address varchar(100),city varchar(100),country varchar(100));
create table Inventory(item_id int primary key,item_name varchar(100),category varchar(100),quantity varchar(100),supplier_id int,purchase_date date,unit_price int,status varchar(100));
create table Feedback(feedback_id int primary key,customer_id int,reservation_id int,rating enum ('1','2','3','4','5'),comments varchar (100),feedback_date date,staff_responsible varchar(100),response varchar(100));
create table Login_Accounts(account_id int primary key,username varchar(100),password varchar(100),role enum('Admin','Employee','Customer'),created_date date,last_login date,status enum ('Active','Inactive'),remarks varchar(100));


INSERT INTO customers (customer_id, first_name, last_name, email, phone, address, city, country) VALUES
(1,'Arun','Kumar','arun.kumar1@example.com',9876543210,'12 MG Road','Chennai','India'),
(2,'Priya','Sharma','priya.sharma2@example.com',9876543211,'45 Anna Nagar','Bangalore','India'),
(3,'Rahul','Verma','rahul.verma3@example.com',9876543212,'78 Park Street','Kolkata','India'),
(4,'Sneha','Reddy','sneha.reddy4@example.com',9876543213,'22 Jubilee Hills','Hyderabad','India'),
(5,'Vikram','Singh','vikram.singh5@example.com',9876543214,'10 Connaught Place','Delhi','India'),
(6,'Anita','Mehta','anita.mehta6@example.com',9876543215,'33 MG Road','Pune','India'),
(7,'Karan','Patel','karan.patel7@example.com',9876543216,'55 Ring Road','Ahmedabad','India'),
(8,'Divya','Iyer','divya.iyer8@example.com',9876543217,'88 Residency Road','Chennai','India'),
(9,'Suresh','Menon','suresh.menon9@example.com',9876543218,'12 Brigade Road','Bangalore','India'),
(10,'Neha','Kapoor','neha.kapoor10@example.com',9876543219,'77 Salt Lake','Kolkata','India'),
(11,'Ravi','Joshi','ravi.joshi11@example.com',9876543220,'19 Banjara Hills','Hyderabad','India'),
(12,'Aarti','Desai','aarti.desai12@example.com',9876543221,'44 Karol Bagh','Delhi','India'),
(13,'Manoj','Gupta','manoj.gupta13@example.com',9876543222,'66 FC Road','Pune','India'),
(14,'Pooja','Chopra','pooja.chopra14@example.com',9876543223,'99 CG Road','Ahmedabad','India'),
(15,'Ajay','Nair','ajay.nair15@example.com',9876543224,'21 Mount Road','Chennai','India'),
(16,'Shalini','Rao','shalini.rao16@example.com',9876543225,'34 MG Road','Bangalore','India'),
(17,'Deepak','Shah','deepak.shah17@example.com',9876543226,'56 Park Circus','Kolkata','India'),
(18,'Meena','Krishnan','meena.krishnan18@example.com',9876543227,'78 Jubilee Hills','Hyderabad','India'),
(19,'Santosh','Yadav','santosh.yadav19@example.com',9876543228,'11 Connaught Place','Delhi','India'),
(20,'Lakshmi','Pillai','lakshmi.pillai20@example.com',9876543229,'22 FC Road','Pune','India'),
(21,'Ramesh','Bhat','ramesh.bhat21@example.com',9876543230,'33 CG Road','Ahmedabad','India'),
(22,'Geeta','Shenoy','geeta.shenoy22@example.com',9876543231,'44 Mount Road','Chennai','India'),
(23,'Ashok','Mishra','ashok.mishra23@example.com',9876543232,'55 MG Road','Bangalore','India'),
(24,'Sunita','Banerjee','sunita.banerjee24@example.com',9876543233,'66 Salt Lake','Kolkata','India'),
(25,'Naveen','Rao','naveen.rao25@example.com',9876543234,'77 Banjara Hills','Hyderabad','India'),
(26,'Kavita','Sharma','kavita.sharma26@example.com',9876543235,'88 Karol Bagh','Delhi','India'),
(27,'Arvind','Patil','arvind.patil27@example.com',9876543236,'12 FC Road','Pune','India'),
(28,'Seema','Deshpande','seema.deshpande28@example.com',9876543237,'23 CG Road','Ahmedabad','India'),
(29,'Mahesh','Menon','mahesh.menon29@example.com',9876543238,'34 Mount Road','Chennai','India'),
(30,'Ritu','Kapoor','ritu.kapoor30@example.com',9876543239,'45 MG Road','Bangalore','India'),
(31,'Gopal','Verma','gopal.verma31@example.com',9876543240,'56 Park Street','Kolkata','India'),
(32,'Anjali','Reddy','anjali.reddy32@example.com',9876543241,'67 Jubilee Hills','Hyderabad','India'),
(33,'Sanjay','Singh','sanjay.singh33@example.com',9876543242,'78 Connaught Place','Delhi','India'),
(34,'Preeti','Mehta','preeti.mehta34@example.com',9876543243,'89 FC Road','Pune','India'),
(35,'Rajesh','Patel','rajesh.patel35@example.com',9876543244,'90 CG Road','Ahmedabad','India'),
(36,'Smita','Iyer','smita.iyer36@example.com',9876543245,'12 Residency Road','Chennai','India'),
(37,'Vivek','Menon','vivek.menon37@example.com',9876543246,'23 Brigade Road','Bangalore','India'),
(38,'Nisha','Joshi','nisha.joshi38@example.com',9876543247,'34 Salt Lake','Kolkata','India'),
(39,'Kiran','Desai','kiran.desai39@example.com',9876543248,'45 Banjara Hills','Hyderabad','India'),
(40,'Alok','Gupta','alok.gupta40@example.com',9876543249,'56 Karol Bagh','Delhi','India'),
(41,'Shreya','Chopra','shreya.chopra41@example.com',9876543250,'67 FC Road','Pune','India'),
(42,'Harish','Nair','harish.nair42@example.com',9876543251,'78 CG Road','Ahmedabad','India'),
(43,'Radhika','Rao','radhika.rao43@example.com',9876543252,'89 Mount Road','Chennai','India'),
(44,'Amit','Shah','amit.shah44@example.com',9876543253,'90 MG Road','Bangalore','India'),
(45,'Bhavna','Krishnan','bhavna.krishnan45@example.com',9876543254,'12 Park Street','Kolkata','India'),
(46,'Suraj','Yadav','suraj.yadav46@example.com',9876543255,'23 Jubilee Hills','Hyderabad','India'),
(47,'Lata','Pillai','lata.pillai47@example.com',9876543256,'34 Connaught Place','Delhi','India'),
(48,'Rohit','Bhat','rohit.bhat48@example.com',9876543257,'45 FC Road','Pune','India'),
(49,'Maya','Shenoy','maya.shenoy49@example.com',9876543258,'56 CG Road','Ahmedabad','India'),
(50,'Meera','Nair','meera.nair50@example.com',9876543259,'88 Marine Drive','Mumbai','India');

select * from customers;

INSERT INTO rooms (room_id, room_number, room_type, capacity, price_per_night, status, floor_number, description) VALUES
(101,101,'Single',1,1500,'available',1,'Cozy single room'),
(102,102,'Double',2,2500,'booked',1,'Comfortable double room'),
(103,103,'Suite',4,5000,'available',2,'Luxury suite with balcony'),
(104,104,'Single',1,1600,'available',2,'Single room with city view'),
(105,105,'Double',2,2700,'booked',2,'Double room with garden view'),
(106,106,'Suite',4,5100,'available',2,'Executive suite with lounge access'),
(107,107,'Single',1,1550,'booked',1,'Compact single room'),
(108,108,'Double',2,2600,'available',1,'Double room with modern decor'),
(109,109,'Suite',4,5200,'booked',3,'Luxury suite with sea view'),
(110,110,'Single',1,1700,'available',3,'Single room with balcony'),
(111,111,'Double',2,2800,'booked',3,'Double room with pool view'),
(112,112,'Suite',4,5300,'available',3,'Presidential suite'),
(113,113,'Single',1,1650,'available',2,'Single room with desk'),
(114,114,'Double',2,2550,'booked',2,'Double room with sofa'),
(115,115,'Suite',4,5400,'available',4,'Luxury suite with jacuzzi'),
(116,116,'Single',1,1750,'booked',4,'Single room near elevator'),
(117,117,'Double',2,2900,'available',4,'Double room with smart TV'),
(118,118,'Suite',4,5500,'booked',4,'Royal suite with dining area'),
(119,119,'Single',1,1800,'available',5,'Single room with garden view'),
(120,120,'Double',2,3000,'booked',5,'Double room with balcony'),
(121,121,'Suite',4,5600,'available',5,'Luxury suite with private bar'),
(122,122,'Single',1,1850,'available',1,'Single room with modern lighting'),
(123,123,'Double',2,3100,'booked',1,'Double room with workspace'),
(124,124,'Suite',4,5700,'available',2,'Executive suite with terrace'),
(125,125,'Single',1,1900,'booked',2,'Single room with wardrobe'),
(126,126,'Double',2,3200,'available',2,'Double room with minibar'),
(127,127,'Suite',4,5800,'booked',3,'Grand suite with piano'),
(128,128,'Single',1,1950,'available',3,'Single room with smart lock'),
(129,129,'Double',2,3300,'booked',3,'Double room with lounge chair'),
(130,130,'Suite',4,5900,'available',3,'Luxury suite with rooftop view'),
(131,131,'Single',1,2000,'available',4,'Single room with soundproofing'),
(132,132,'Double',2,3400,'booked',4,'Double room with king bed'),
(133,133,'Suite',4,6000,'available',4,'Presidential suite with office'),
(134,134,'Single',1,2050,'booked',5,'Single room with reading lamp'),
(135,135,'Double',2,3500,'available',5,'Double room with balcony'),
(136,136,'Suite',4,6100,'booked',5,'Royal suite with private pool'),
(137,137,'Single',1,2100,'available',1,'Single room with modern furniture'),
(138,138,'Double',2,3600,'booked',1,'Double room with sofa bed'),
(139,139,'Suite',4,6200,'available',2,'Luxury suite with bar counter'),
(140,140,'Single',1,2150,'available',2,'Single room with smart TV'),
(141,141,'Double',2,3700,'booked',2,'Double room with balcony'),
(142,142,'Suite',4,6300,'available',3,'Executive suite with library'),
(143,143,'Single',1,2200,'booked',3,'Single room with desk'),
(144,144,'Double',2,3800,'available',3,'Double room with modern decor'),
(145,145,'Suite',4,6400,'booked',4,'Presidential suite with lounge'),
(146,146,'Single',1,2250,'available',4,'Single room with garden view'),
(147,147,'Double',2,3900,'booked',4,'Double room with workspace'),
(148,148,'Suite',4,6500,'available',5,'Luxury suite with jacuzzi'),
(149,149,'Single',1,2300,'booked',5,'Single room with balcony'),
(150,150,'Suite',4,6600,'available',5,'Executive suite with lounge access');

select * from rooms;

INSERT INTO reservation (reservation_id, customer_id, room_id, check_in_date, check_out_date, total_amount, status, booking_date) VALUES
(1,1,101,'2026-01-05','2026-01-07',3000,'confirmed','2026-01-02'),
(2,2,102,'2026-01-10','2026-01-12',5000,'cancelled','2026-01-07'),
(3,3,103,'2026-01-15','2026-01-18',15000,'confirmed','2026-01-12'),
(4,4,104,'2026-01-20','2026-01-22',3200,'confirmed','2026-01-17'),
(5,5,105,'2026-01-25','2026-01-28',8100,'cancelled','2026-01-22'),
(6,6,106,'2026-02-01','2026-02-03',10200,'confirmed','2026-01-29'),
(7,7,107,'2026-02-05','2026-02-06',1550,'confirmed','2026-02-02'),
(8,8,108,'2026-02-08','2026-02-10',5200,'cancelled','2026-02-05'),
(9,9,109,'2026-02-12','2026-02-15',15600,'confirmed','2026-02-09'),
(10,10,110,'2026-02-18','2026-02-20',3400,'confirmed','2026-02-15'),
(11,11,111,'2026-02-22','2026-02-25',8400,'cancelled','2026-02-19'),
(12,12,112,'2026-02-28','2026-03-02',15900,'confirmed','2026-02-25'),
(13,13,113,'2026-03-05','2026-03-07',3300,'confirmed','2026-03-02'),
(14,14,114,'2026-03-10','2026-03-12',5100,'cancelled','2026-03-07'),
(15,15,115,'2026-03-15','2026-03-18',16200,'confirmed','2026-03-12'),
(16,16,116,'2026-03-20','2026-03-21',1750,'confirmed','2026-03-17'),
(17,17,117,'2026-03-25','2026-03-27',5800,'cancelled','2026-03-22'),
(18,18,118,'2026-03-30','2026-04-02',16500,'confirmed','2026-03-27'),
(19,19,119,'2026-04-05','2026-04-07',3600,'confirmed','2026-04-02'),
(20,20,120,'2026-04-10','2026-04-13',9000,'cancelled','2026-04-07'),
(21,21,121,'2026-04-15','2026-04-18',22400,'confirmed','2026-04-12'),
(22,22,122,'2026-04-20','2026-04-22',3700,'confirmed','2026-04-17'),
(23,23,123,'2026-04-25','2026-04-27',6200,'cancelled','2026-04-22'),
(24,24,124,'2026-04-30','2026-05-03',17100,'confirmed','2026-04-27'),
(25,25,125,'2026-05-05','2026-05-07',3800,'confirmed','2026-05-02'),
(26,26,126,'2026-05-10','2026-05-12',6400,'cancelled','2026-05-07'),
(27,27,127,'2026-05-15','2026-05-18',17400,'confirmed','2026-05-12'),
(28,28,128,'2026-05-20','2026-05-22',3900,'confirmed','2026-05-17'),
(29,29,129,'2026-05-25','2026-05-27',6600,'cancelled','2026-05-22'),
(30,30,130,'2026-05-30','2026-06-02',17700,'confirmed','2026-05-27'),
(31,31,131,'2026-06-05','2026-06-07',4000,'confirmed','2026-06-02'),
(32,32,132,'2026-06-10','2026-06-13',10200,'cancelled','2026-06-07'),
(33,33,133,'2026-06-15','2026-06-18',18000,'confirmed','2026-06-12'),
(34,34,134,'2026-06-20','2026-06-21',2050,'confirmed','2026-06-17'),
(35,35,135,'2026-06-25','2026-06-27',7000,'cancelled','2026-06-22'),
(36,36,136,'2026-06-30','2026-07-03',18300,'confirmed','2026-06-27'),
(37,37,137,'2026-07-05','2026-07-07',4200,'confirmed','2026-07-02'),
(38,38,138,'2026-07-10','2026-07-12',7200,'cancelled','2026-07-07'),
(39,39,139,'2026-07-15','2026-07-18',18600,'confirmed','2026-07-12'),
(40,40,140,'2026-07-20','2026-07-22',4300,'confirmed','2026-07-17'),
(41,41,141,'2026-07-25','2026-07-27',7400,'cancelled','2026-07-22'),
(42,42,142,'2026-07-30','2026-08-02',18900,'confirmed','2026-07-27'),
(43,43,143,'2026-08-05','2026-08-07',4400,'confirmed','2026-08-02'),
(44,44,144,'2026-08-10','2026-08-12',7600,'cancelled','2026-08-07'),
(45,45,145,'2026-08-15','2026-08-18',19200,'confirmed','2026-08-12'),
(46,46,146,'2026-08-20','2026-08-22',4500,'confirmed','2026-08-17'),
(47,47,147,'2026-08-25','2026-08-27',7800,'cancelled','2026-08-22'),
(48,48,148,'2026-08-30','2026-09-02',19500,'confirmed','2026-08-27'),
(49,49,149,'2026-09-05','2026-09-07',4600,'confirmed','2026-09-02'),
(50,50,150,'2026-09-10','2026-09-13',19800,'cancelled','2026-09-07');

select * from reservation;

INSERT INTO payments (payment_id, reservation_id, payment_date, amount, payment_method, transaction_id, status, remarks) VALUES
(1,1,'2026-01-06',3000,'card',10001,'success','Paid in full'),
(2,2,'2026-01-11',5000,'cash',10002,'fail','Payment declined'),
(3,3,'2026-01-16',15000,'upi',10003,'success','Paid via UPI'),
(4,4,'2026-01-21',3200,'card',10004,'success','Paid in full'),
(5,5,'2026-01-26',8100,'cash',10005,'fail','Insufficient funds'),
(6,6,'2026-02-02',10200,'upi',10006,'success','Paid via UPI'),
(7,7,'2026-02-05',1550,'card',10007,'success','Paid in full'),
(8,8,'2026-02-09',5200,'cash',10008,'fail','Payment error'),
(9,9,'2026-02-13',15600,'upi',10009,'success','Paid via UPI'),
(10,10,'2026-02-19',3400,'card',10010,'success','Paid in full'),
(11,11,'2026-02-23',8400,'cash',10011,'fail','Transaction failed'),
(12,12,'2026-03-01',15900,'upi',10012,'success','Paid via UPI'),
(13,13,'2026-03-06',3300,'card',10013,'success','Paid in full'),
(14,14,'2026-03-11',5100,'cash',10014,'fail','Payment declined'),
(15,15,'2026-03-16',16200,'upi',10015,'success','Paid via UPI'),
(16,16,'2026-03-21',1750,'card',10016,'success','Paid in full'),
(17,17,'2026-03-26',5800,'cash',10017,'fail','Payment error'),
(18,18,'2026-03-31',16500,'upi',10018,'success','Paid via UPI'),
(19,19,'2026-04-06',3600,'card',10019,'success','Paid in full'),
(20,20,'2026-04-11',9000,'cash',10020,'fail','Transaction failed'),
(21,21,'2026-04-16',22400,'upi',10021,'success','Paid via UPI'),
(22,22,'2026-04-21',3700,'card',10022,'success','Paid in full'),
(23,23,'2026-04-26',6200,'cash',10023,'fail','Payment declined'),
(24,24,'2026-05-01',17100,'upi',10024,'success','Paid via UPI'),
(25,25,'2026-05-06',3800,'card',10025,'success','Paid in full'),
(26,26,'2026-05-11',6400,'cash',10026,'fail','Payment error'),
(27,27,'2026-05-16',17400,'upi',10027,'success','Paid via UPI'),
(28,28,'2026-05-21',3900,'card',10028,'success','Paid in full'),
(29,29,'2026-05-26',6600,'cash',10029,'fail','Transaction failed'),
(30,30,'2026-05-31',17700,'upi',10030,'success','Paid via UPI'),
(31,31,'2026-06-06',4000,'card',10031,'success','Paid in full'),
(32,32,'2026-06-11',10200,'cash',10032,'fail','Payment declined'),
(33,33,'2026-06-16',18000,'upi',10033,'success','Paid via UPI'),
(34,34,'2026-06-21',2050,'card',10034,'success','Paid in full'),
(35,35,'2026-06-26',7000,'cash',10035,'fail','Payment error'),
(36,36,'2026-07-01',18300,'upi',10036,'success','Paid via UPI'),
(37,37,'2026-07-06',4200,'card',10037,'success','Paid in full'),
(38,38,'2026-07-11',7200,'cash',10038,'fail','Transaction failed'),
(39,39,'2026-07-16',18600,'upi',10039,'success','Paid via UPI'),
(40,40,'2026-07-21',4300,'card',10040,'success','Paid in full'),
(41,41,'2026-07-26',7400,'cash',10041,'fail','Payment declined'),
(42,42,'2026-07-31',18900,'upi',10042,'success','Paid via UPI'),
(43,43,'2026-08-06',4400,'card',10043,'success','Paid in full'),
(44,44,'2026-08-11',7600,'cash',10044,'fail','Payment error'),
(45,45,'2026-08-16',19200,'upi',10045,'success','Paid via UPI'),
(46,46,'2026-08-21',4500,'card',10046,'success','Paid in full'),
(47,47,'2026-08-26',7800,'cash',10047,'fail','Transaction failed'),
(48,48,'2026-08-31',19500,'upi',10048,'success','Paid via UPI'),
(49,49,'2026-09-06',4600,'card',10049,'success','Paid in full'),
(50,50,'2026-09-11',19800,'cash',10050,'fail','Payment declined');

select * from payments;

INSERT INTO employees (employee_id, first_name, last_name, role, email, phone, hire_date, salary) VALUES
('EMP001','Arun','Kumar','manager','arun.kumar@hotel.com',900000001,'2020-01-15',60000),
('EMP002','Priya','Sharma','receptionist','priya.sharma@hotel.com',900000002,'2020-03-20',35000),
('EMP003','Rahul','Verma','housekeeping','rahul.verma@hotel.com',900000003,'2020-05-10',25000),
('EMP004','Sneha','Reddy','manager','sneha.reddy@hotel.com',900000004,'2020-07-01',62000),
('EMP005','Vikram','Singh','receptionist','vikram.singh@hotel.com',900000005,'2020-09-12',34000),
('EMP006','Anita','Mehta','housekeeping','anita.mehta@hotel.com',900000006,'2020-11-05',26000),
('EMP007','Karan','Patel','manager','karan.patel@hotel.com',900000007,'2021-01-18',61000),
('EMP008','Divya','Iyer','receptionist','divya.iyer@hotel.com',900000008,'2021-03-22',35500),
('EMP009','Suresh','Menon','housekeeping','suresh.menon@hotel.com',900000009,'2021-05-14',24500),
('EMP010','Neha','Kapoor','manager','neha.kapoor@hotel.com',900000010,'2021-07-09',63000),
('EMP011','Ravi','Joshi','receptionist','ravi.joshi@hotel.com',900000011,'2021-09-25',36000),
('EMP012','Aarti','Desai','housekeeping','aarti.desai@hotel.com',900000012,'2021-11-30',25500),
('EMP013','Manoj','Gupta','manager','manoj.gupta@hotel.com',900000013,'2022-01-12',64000),
('EMP014','Pooja','Chopra','receptionist','pooja.chopra@hotel.com',900000014,'2022-03-05',37000),
('EMP015','Ajay','Nair','housekeeping','ajay.nair@hotel.com',900000015,'2022-05-19',26500),
('EMP016','Shalini','Rao','manager','shalini.rao@hotel.com',900000016,'2022-07-23',65000),
('EMP017','Deepak','Shah','receptionist','deepak.shah@hotel.com',900000017,'2022-09-10',34500),
('EMP018','Meena','Krishnan','housekeeping','meena.krishnan@hotel.com',900000018,'2022-11-28',27000),
('EMP019','Santosh','Yadav','manager','santosh.yadav@hotel.com',900000019,'2023-01-15',66000),
('EMP020','Lakshmi','Pillai','receptionist','lakshmi.pillai@hotel.com',900000020,'2023-03-07',35500),
('EMP021','Ramesh','Bhat','housekeeping','ramesh.bhat@hotel.com',900000021,'2023-05-22',28000),
('EMP022','Geeta','Shenoy','manager','geeta.shenoy@hotel.com',900000022,'2023-07-18',67000),
('EMP023','Ashok','Mishra','receptionist','ashok.mishra@hotel.com',900000023,'2023-09-02',36500),
('EMP024','Sunita','Banerjee','housekeeping','sunita.banerjee@hotel.com',900000024,'2023-11-11',29000),
('EMP025','Naveen','Rao','manager','naveen.rao@hotel.com',900000025,'2024-01-20',68000),
('EMP026','Kavita','Sharma','receptionist','kavita.sharma@hotel.com',900000026,'2024-03-15',37500),
('EMP027','Arvind','Patil','housekeeping','arvind.patil@hotel.com',900000027,'2024-05-30',30000),
('EMP028','Seema','Deshpande','manager','seema.deshpande@hotel.com',900000028,'2024-07-25',69000),
('EMP029','Mahesh','Menon','receptionist','mahesh.menon@hotel.com',900000029,'2024-09-08',38500),
('EMP030','Ritu','Kapoor','housekeeping','ritu.kapoor@hotel.com',900000030,'2024-11-19',31000),
('EMP031','Gopal','Verma','manager','gopal.verma@hotel.com',900000031,'2025-01-10',70000),
('EMP032','Anjali','Reddy','receptionist','anjali.reddy@hotel.com',900000032,'2025-03-04',39500),
('EMP033','Sanjay','Singh','housekeeping','sanjay.singh@hotel.com',900000033,'2025-05-16',32000),
('EMP034','Preeti','Mehta','manager','preeti.mehta@hotel.com',900000034,'2025-07-21',71000),
('EMP035','Rajesh','Patel','receptionist','rajesh.patel@hotel.com',900000035,'2025-09-12',40500),
('EMP036','Smita','Iyer','housekeeping','smita.iyer@hotel.com',900000036,'2025-11-27',33000),
('EMP037','Vivek','Menon','manager','vivek.menon@hotel.com',900000037,'2020-02-14',62000),
('EMP038','Nisha','Joshi','receptionist','nisha.joshi@hotel.com',900000038,'2020-04-18',35000),
('EMP039','Kiran','Desai','housekeeping','kiran.desai@hotel.com',900000039,'2020-06-22',26000),
('EMP040','Alok','Gupta','manager','alok.gupta@hotel.com',900000040,'2020-08-30',63000),
('EMP041','Shreya','Chopra','receptionist','shreya.chopra@hotel.com',900000041,'2020-10-25',36000),
('EMP042','Harish','Nair','housekeeping','harish.nair@hotel.com',900000042,'2021-01-05',27000),
('EMP043','Radhika','Rao','manager','radhika.rao@hotel.com',900000043,'2021-03-12',64000),
('EMP044','Amit','Shah','receptionist','amit.shah@hotel.com',900000044,'2021-05-19',37000),
('EMP045','Bhavna','Krishnan','housekeeping','bhavna.krishnan@hotel.com',900000045,'2021-07-28',28000),
('EMP046','Suraj','Yadav','manager','suraj.yadav@hotel.com',900000046,'2021-09-15',65000),
('EMP047','Lata','Pillai','receptionist','lata.pillai@hotel.com',900000047,'2021-11-22',38000),
('EMP048','Rohit','Bhat','housekeeping','rohit.bhat@hotel.com',900000048,'2022-01-30',29000),
('EMP049','Maya','Shenoy','manager','maya.shenoy@hotel.com',900000049,'2022-03-18',66000),
('EMP050','Meera','Nair','receptionist','meera.nair@hotel.com',900000050,'2022-05-25',39000);

select * from employees ;

INSERT INTO services (service_id, service, description, price, availability, duration, service_type, remarks) VALUES
(1,'spa','Full body massage',3000,'yes','1 hour','Wellness','Popular'),
(2,'laundry','Wash and fold',400,'yes','2 hours','Cleaning','Standard'),
(3,'food delivery','Breakfast combo',500,'no','30 mins','Dining','Seasonal'),
(4,'spa','Aromatherapy session',3500,'yes','1.5 hours','Wellness','Premium'),
(5,'laundry','Dry cleaning suit',700,'yes','3 hours','Cleaning','Premium'),
(6,'food delivery','Lunch thali',800,'yes','45 mins','Dining','Popular'),
(7,'spa','Facial treatment',2500,'no','1 hour','Wellness','Seasonal'),
(8,'laundry','Ironing clothes',300,'yes','1 hour','Cleaning','Standard'),
(9,'food delivery','Dinner platter',1200,'yes','1 hour','Dining','Premium'),
(10,'spa','Couple spa package',5000,'yes','2 hours','Wellness','Premium'),
(11,'laundry','Curtain cleaning',600,'no','4 hours','Cleaning','Seasonal'),
(12,'food delivery','Snacks combo',400,'yes','30 mins','Dining','Popular'),
(13,'spa','Head massage',2000,'yes','45 mins','Wellness','Standard'),
(14,'laundry','Bed sheet wash',500,'yes','2 hours','Cleaning','Popular'),
(15,'food delivery','South Indian meal',700,'no','40 mins','Dining','Seasonal'),
(16,'spa','Foot reflexology',2800,'yes','1 hour','Wellness','Premium'),
(17,'laundry','Blanket cleaning',800,'yes','3 hours','Cleaning','Premium'),
(18,'food delivery','Chinese combo',900,'yes','50 mins','Dining','Popular'),
(19,'spa','Hot stone therapy',4000,'no','1.5 hours','Wellness','Seasonal'),
(20,'laundry','Quick wash',200,'yes','1 hour','Cleaning','Standard'),
(21,'food delivery','Pizza meal',1000,'yes','45 mins','Dining','Popular'),
(22,'spa','Detox spa',3200,'yes','1 hour','Wellness','Premium'),
(23,'laundry','Carpet cleaning',750,'no','5 hours','Cleaning','Seasonal'),
(24,'food delivery','Burger combo',600,'yes','30 mins','Dining','Standard'),
(25,'spa','Skin rejuvenation',3500,'yes','1.5 hours','Wellness','Premium'),
(26,'laundry','Saree dry clean',650,'yes','3 hours','Cleaning','Popular'),
(27,'food delivery','North Indian thali',850,'no','50 mins','Dining','Seasonal'),
(28,'spa','Thai massage',4200,'yes','2 hours','Wellness','Premium'),
(29,'laundry','Kids clothes wash',300,'yes','1.5 hours','Cleaning','Standard'),
(30,'food delivery','Continental platter',1100,'yes','1 hour','Dining','Premium'),
(31,'spa','Body scrub',2800,'no','1 hour','Wellness','Seasonal'),
(32,'laundry','Office wear wash',450,'yes','2 hours','Cleaning','Standard'),
(33,'food delivery','Biryani combo',900,'yes','45 mins','Dining','Popular'),
(34,'spa','Luxury spa',4800,'yes','2 hours','Wellness','Premium'),
(35,'laundry','Shoe cleaning',500,'no','3 hours','Cleaning','Seasonal'),
(36,'food delivery','Vegan meal',700,'yes','40 mins','Dining','Standard'),
(37,'spa','Ayurvedic massage',3700,'yes','1.5 hours','Wellness','Popular'),
(38,'laundry','Quick iron',250,'yes','1 hour','Cleaning','Standard'),
(39,'food delivery','Family dinner pack',1500,'no','1 hour','Dining','Seasonal'),
(40,'spa','Couple therapy',4500,'yes','2 hours','Wellness','Premium'),
(41,'laundry','Festival clothes wash',600,'yes','2 hours','Cleaning','Popular'),
(42,'food delivery','Street food combo',500,'yes','30 mins','Dining','Standard'),
(43,'spa','Relaxation spa',3100,'no','1 hour','Wellness','Seasonal'),
(44,'laundry','Heavy load wash',700,'yes','3 hours','Cleaning','Premium'),
(45,'food delivery','Italian pasta meal',950,'yes','50 mins','Dining','Popular'),
(46,'spa','Deep tissue massage',3900,'yes','1.5 hours','Wellness','Premium'),
(47,'laundry','Woolen wash',550,'no','3 hours','Cleaning','Seasonal'),
(48,'food delivery','Healthy salad pack',600,'yes','30 mins','Dining','Standard'),
(49,'spa','Luxury facial',3400,'yes','1 hour','Wellness','Premium'),
(50,'laundry','Daily wear wash',400,'yes','2 hours','Cleaning','Standard');

select * from services;

INSERT INTO Service_Bookings (service_booking_id, reservation_id, service_id, booking_date, quantity, total_cost, status, remarks) VALUES
(1,1,1,'2026-01-05',1,3000,'completed','Good service'),
(2,2,2,'2026-01-10',2,800,'pending','Laundry in progress'),
(3,3,3,'2026-01-15',1,500,'completed','Delivered on time'),
(4,4,4,'2026-01-20',1,3500,'completed','Premium spa'),
(5,5,5,'2026-01-25',2,1400,'cancelled','Customer cancelled'),
(6,6,6,'2026-02-01',1,800,'completed','Food delivered'),
(7,7,7,'2026-02-05',1,2500,'completed','Facial done'),
(8,8,8,'2026-02-08',3,900,'pending','Ironing clothes'),
(9,9,9,'2026-02-12',2,2400,'completed','Dinner served'),
(10,10,10,'2026-02-18',1,5000,'completed','Couple spa'),
(11,11,11,'2026-02-22',1,600,'cancelled','Curtain cleaning cancelled'),
(12,12,12,'2026-02-28',2,800,'completed','Snacks delivered'),
(13,13,13,'2026-03-05',1,2000,'completed','Head massage'),
(14,14,14,'2026-03-10',2,1000,'pending','Laundry ongoing'),
(15,15,15,'2026-03-15',1,700,'completed','South Indian meal'),
(16,16,16,'2026-03-20',1,2800,'completed','Foot reflexology'),
(17,17,17,'2026-03-25',2,1600,'completed','Blanket cleaning'),
(18,18,18,'2026-03-30',1,900,'completed','Chinese combo'),
(19,19,19,'2026-04-05',1,4000,'cancelled','Spa cancelled'),
(20,20,20,'2026-04-10',3,600,'completed','Quick wash'),
(21,21,21,'2026-04-15',1,1000,'completed','Pizza meal'),
(22,22,22,'2026-04-20',1,3200,'completed','Detox spa'),
(23,23,23,'2026-04-25',2,1500,'pending','Carpet cleaning'),
(24,24,24,'2026-04-30',1,600,'completed','Burger combo'),
(25,25,25,'2026-05-05',1,3500,'completed','Skin rejuvenation'),
(26,26,26,'2026-05-10',2,1300,'completed','Saree dry clean'),
(27,27,27,'2026-05-15',1,850,'completed','North Indian thali'),
(28,28,28,'2026-05-20',1,4200,'completed','Thai massage'),
(29,29,29,'2026-05-25',3,900,'pending','Kids clothes wash'),
(30,30,30,'2026-05-30',1,1100,'completed','Continental platter'),
(31,31,31,'2026-06-05',1,2800,'completed','Body scrub'),
(32,32,32,'2026-06-10',2,900,'completed','Office wear wash'),
(33,33,33,'2026-06-15',1,900,'completed','Biryani combo'),
(34,34,34,'2026-06-20',1,4800,'completed','Luxury spa'),
(35,35,35,'2026-06-25',1,500,'cancelled','Shoe cleaning cancelled'),
(36,36,36,'2026-06-30',1,700,'completed','Vegan meal'),
(37,37,37,'2026-07-05',1,3700,'completed','Ayurvedic massage'),
(38,38,38,'2026-07-10',2,500,'completed','Quick iron'),
(39,39,39,'2026-07-15',1,1500,'completed','Family dinner pack'),
(40,40,40,'2026-07-20',1,4500,'completed','Couple therapy'),
(41,41,41,'2026-07-25',2,1200,'completed','Festival clothes wash'),
(42,42,42,'2026-07-30',1,500,'completed','Street food combo'),
(43,43,43,'2026-08-05',1,3100,'completed','Relaxation spa'),
(44,44,44,'2026-08-10',2,1400,'pending','Heavy load wash'),
(45,45,45,'2026-08-15',1,950,'completed','Italian pasta meal'),
(46,46,46,'2026-08-20',1,3900,'completed','Deep tissue massage'),
(47,47,47,'2026-08-25',1,550,'cancelled','Woolen wash cancelled'),
(48,48,48,'2026-08-30',1,600,'completed','Healthy salad pack'),
(49,49,49,'2026-09-05',1,3400,'completed','Luxury facial'),
(50,50,50,'2026-09-10',2,800,'completed','Daily wear wash');

select * from service_bookings;

INSERT INTO Room_Service (service_id, room_id, service_type, request_date, completion_date, status, employee_id, remarks) VALUES
(1,101,'Cleaning','2026-01-05','2026-01-06','completed',1,'Done well'),
(2,102,'Food Delivery','2026-01-07','2026-01-07','completed',2,'Delivered hot'),
(3,103,'Cleaning','2026-01-10','2026-01-11','pending',3,'Delayed'),
(4,104,'Food Delivery','2026-01-12','2026-01-12','completed',4,'On time'),
(5,105,'Cleaning','2026-01-15','2026-01-16','cancelled',5,'Cancelled by guest'),
(6,106,'Food Delivery','2026-01-18','2026-01-18','completed',6,'Delivered'),
(7,107,'Cleaning','2026-01-20','2026-01-21','completed',7,'Well done'),
(8,108,'Food Delivery','2026-01-22','2026-01-22','pending',8,'Delayed'),
(9,109,'Cleaning','2026-01-25','2026-01-26','completed',9,'Done well'),
(10,110,'Food Delivery','2026-01-27','2026-01-27','completed',10,'Delivered hot'),
(11,111,'Cleaning','2026-01-30','2026-01-31','pending',11,'Delayed'),
(12,112,'Food Delivery','2026-02-02','2026-02-02','completed',12,'On time'),
(13,113,'Cleaning','2026-02-04','2026-02-05','completed',13,'Done well'),
(14,114,'Food Delivery','2026-02-07','2026-02-07','cancelled',14,'Cancelled by guest'),
(15,115,'Cleaning','2026-02-09','2026-02-10','completed',15,'Well done'),
(16,116,'Food Delivery','2026-02-12','2026-02-12','completed',16,'Delivered hot'),
(17,117,'Cleaning','2026-02-14','2026-02-15','pending',17,'Delayed'),
(18,118,'Food Delivery','2026-02-17','2026-02-17','completed',18,'On time'),
(19,119,'Cleaning','2026-02-19','2026-02-20','completed',19,'Done well'),
(20,120,'Food Delivery','2026-02-22','2026-02-22','completed',20,'Delivered hot'),
(21,121,'Cleaning','2026-02-24','2026-02-25','pending',21,'Delayed'),
(22,122,'Food Delivery','2026-02-27','2026-02-27','completed',22,'On time'),
(23,123,'Cleaning','2026-03-01','2026-03-02','completed',23,'Well done'),
(24,124,'Food Delivery','2026-03-04','2026-03-04','cancelled',24,'Cancelled by guest'),
(25,125,'Cleaning','2026-03-06','2026-03-07','completed',25,'Done well'),
(26,126,'Food Delivery','2026-03-09','2026-03-09','completed',26,'Delivered hot'),
(27,127,'Cleaning','2026-03-11','2026-03-12','pending',27,'Delayed'),
(28,128,'Food Delivery','2026-03-14','2026-03-14','completed',28,'On time'),
(29,129,'Cleaning','2026-03-16','2026-03-17','completed',29,'Well done'),
(30,130,'Food Delivery','2026-03-19','2026-03-19','completed',30,'Delivered hot'),
(31,131,'Cleaning','2026-03-21','2026-03-22','pending',31,'Delayed'),
(32,132,'Food Delivery','2026-03-24','2026-03-24','completed',32,'On time'),
(33,133,'Cleaning','2026-03-26','2026-03-27','completed',33,'Done well'),
(34,134,'Food Delivery','2026-03-29','2026-03-29','cancelled',34,'Cancelled by guest'),
(35,135,'Cleaning','2026-03-31','2026-04-01','completed',35,'Well done'),
(36,136,'Food Delivery','2026-04-03','2026-04-03','completed',36,'Delivered hot'),
(37,137,'Cleaning','2026-04-05','2026-04-06','pending',37,'Delayed'),
(38,138,'Food Delivery','2026-04-08','2026-04-08','completed',38,'On time'),
(39,139,'Cleaning','2026-04-10','2026-04-11','completed',39,'Done well'),
(40,140,'Food Delivery','2026-04-13','2026-04-13','completed',40,'Delivered hot'),
(41,141,'Cleaning','2026-04-15','2026-04-16','pending',41,'Delayed'),
(42,142,'Food Delivery','2026-04-18','2026-04-18','completed',42,'On time'),
(43,143,'Cleaning','2026-04-20','2026-04-21','completed',43,'Well done'),
(44,144,'Food Delivery','2026-04-23','2026-04-23','cancelled',44,'Cancelled by guest'),
(45,145,'Cleaning','2026-04-25','2026-04-26','completed',45,'Done well'),
(46,146,'Food Delivery','2026-04-28','2026-04-28','completed',46,'Delivered hot'),
(47,147,'Cleaning','2026-04-30','2026-05-01','pending',47,'Delayed'),
(48,148,'Food Delivery','2026-05-03','2026-05-03','completed',48,'On time'),
(49,149,'Cleaning','2026-05-05','2026-05-06','completed',49,'Well done'),
(50,150,'Food Delivery','2026-05-08','2026-05-08','completed',50,'Delivered hot');

select * from Room_service;

INSERT INTO Suppliers (supplier_id, supplier_name, contact_name, phone, email, address, city, country) VALUES
(1,'FreshFoods Ltd','Arun Kumar',910000001,'arun@freshfoods.com','12 MG Road','Chennai','India'),
(2,'CleanCare Services','Priya Sharma',910000002,'priya@cleancare.com','45 Anna Nagar','Bangalore','India'),
(3,'Elite Linen Co','Rahul Verma',910000003,'rahul@elinenco.com','78 Park Street','Kolkata','India'),
(4,'SpaEssentials','Sneha Reddy',910000004,'sneha@spaessentials.com','22 Jubilee Hills','Hyderabad','India'),
(5,'DailyGrocers','Vikram Singh',910000005,'vikram@dailygrocers.com','10 Connaught Place','Delhi','India'),
(6,'LaundryPro','Anita Mehta',910000006,'anita@laundrypro.com','33 MG Road','Pune','India'),
(7,'FoodExpress','Karan Patel',910000007,'karan@foodexpress.com','55 Ring Road','Ahmedabad','India'),
(8,'WellnessWorld','Divya Iyer',910000008,'divya@wellnessworld.com','88 Residency Road','Chennai','India'),
(9,'UrbanClean','Suresh Menon',910000009,'suresh@urbanclean.com','12 Brigade Road','Bangalore','India'),
(10,'RoyalFoods','Neha Kapoor',910000010,'neha@royalfoods.com','77 Salt Lake','Kolkata','India'),
(11,'ComfortSupplies','Ravi Joshi',910000011,'ravi@comfortsupplies.com','19 Banjara Hills','Hyderabad','India'),
(12,'PrimeGrocers','Aarti Desai',910000012,'aarti@primegrocers.com','44 Karol Bagh','Delhi','India'),
(13,'EcoLaundry','Manoj Gupta',910000013,'manoj@ecolaundry.com','66 FC Road','Pune','India'),
(14,'SpaDelight','Pooja Chopra',910000014,'pooja@spadelight.com','99 CG Road','Ahmedabad','India'),
(15,'FreshHarvest','Ajay Nair',910000015,'ajay@freshharvest.com','21 Mount Road','Chennai','India'),
(16,'QuickClean','Shalini Rao',910000016,'shalini@quickclean.com','34 MG Road','Bangalore','India'),
(17,'HealthyFoods','Deepak Shah',910000017,'deepak@healthyfoods.com','56 Park Circus','Kolkata','India'),
(18,'LuxurySpaSupplies','Meena Krishnan',910000018,'meena@luxuryspa.com','78 Jubilee Hills','Hyderabad','India'),
(19,'MetroGrocers','Santosh Yadav',910000019,'santosh@metrogrocers.com','11 Connaught Place','Delhi','India'),
(20,'SmartLaundry','Lakshmi Pillai',910000020,'lakshmi@smartlaundry.com','22 FC Road','Pune','India'),
(21,'ZenSpa','Ramesh Bhat',910000021,'ramesh@zenspa.com','33 CG Road','Ahmedabad','India'),
(22,'OrganicFoods','Geeta Shenoy',910000022,'geeta@organicfoods.com','44 Mount Road','Chennai','India'),
(23,'CityClean','Ashok Mishra',910000023,'ashok@cityclean.com','55 MG Road','Bangalore','India'),
(24,'TasteHub','Sunita Banerjee',910000024,'sunita@tastehub.com','66 Salt Lake','Kolkata','India'),
(25,'EliteSupplies','Naveen Rao',910000025,'naveen@elitesupplies.com','77 Banjara Hills','Hyderabad','India'),
(26,'DailyNeeds','Kavita Sharma',910000026,'kavita@dailyneeds.com','88 Karol Bagh','Delhi','India'),
(27,'LaundryKing','Arvind Patil',910000027,'arvind@laundryking.com','12 FC Road','Pune','India'),
(28,'SpaCare','Seema Deshpande',910000028,'seema@spacare.com','23 CG Road','Ahmedabad','India'),
(29,'FreshChoice','Mahesh Menon',910000029,'mahesh@freshchoice.com','34 Mount Road','Chennai','India'),
(30,'UrbanFoods','Ritu Kapoor',910000030,'ritu@urbanfoods.com','45 MG Road','Bangalore','India'),
(31,'CleanPro','Gopal Verma',910000031,'gopal@cleanpro.com','56 Park Street','Kolkata','India'),
(32,'SpaElite','Anjali Reddy',910000032,'anjali@spaelite.com','67 Jubilee Hills','Hyderabad','India'),
(33,'DailyMart','Sanjay Singh',910000033,'sanjay@dailymart.com','78 Connaught Place','Delhi','India'),
(34,'LaundryWorks','Preeti Mehta',910000034,'preeti@laundryworks.com','89 FC Road','Pune','India'),
(35,'WellnessSupplies','Rajesh Patel',910000035,'rajesh@wellnesssupplies.com','90 CG Road','Ahmedabad','India'),
(36,'FreshPoint','Smita Iyer',910000036,'smita@freshpoint.com','12 Residency Road','Chennai','India'),
(37,'QuickFoods','Vivek Menon',910000037,'vivek@quickfoods.com','23 Brigade Road','Bangalore','India'),
(38,'EcoClean','Nisha Joshi',910000038,'nisha@ecoclean.com','34 Salt Lake','Kolkata','India'),
(39,'SpaWorld','Kiran Desai',910000039,'kiran@spaworld.com','45 Banjara Hills','Hyderabad','India'),
(40,'RoyalSupplies','Alok Gupta',910000040,'alok@royalsupplies.com','56 Karol Bagh','Delhi','India'),
(41,'HealthyChoice','Shreya Chopra',910000041,'shreya@healthychoice.com','67 FC Road','Pune','India'),
(42,'LaundryExpress','Harish Nair',910000042,'harish@laundryexpress.com','78 CG Road','Ahmedabad','India'),
(43,'SpaHeaven','Radhika Rao',910000043,'radhika@spaheaven.com','89 Mount Road','Chennai','India'),
(44,'FoodKing','Amit Shah',910000044,'amit@foodking.com','90 MG Road','Bangalore','India'),
(45,'CleanWorks','Bhavna Krishnan',910000045,'bhavna@cleanworks.com','12 Park Street','Kolkata','India'),
(46,'FreshMart','Suraj Yadav',910000046,'suraj@freshmart.com','23 Jubilee Hills','Hyderabad','India'),
(47,'WellnessCare','Lata Pillai',910000047,'lata@wellnesscare.com','34 Connaught Place','Delhi','India'),
(48,'UrbanSupplies','Rohit Bhat',910000048,'rohit@urbansupplies.com','45 FC Road','Pune','India'),
(49,'EcoFoods','Maya Shenoy',910000049,'maya@ecofoods.com','56 CG Road','Ahmedabad','India'),
(50,'PremiumGrocers','Meera Nair',910000050,'meera@premiumgrocers.com','88 Marine Drive','Mumbai','India');

select * from suppliers;

INSERT INTO Inventory (item_id, item_name, category, quantity, supplier_id, purchase_date, unit_price, status) VALUES
(1,'Bath Towels','Linen','50 units',1,'2025-01-10',200,'available'),
(2,'Shampoo Bottles','Spa','100 units',2,'2025-02-15',150,'available'),
(3,'Rice Bags','Food','200 kg',3,'2025-03-05',60,'available'),
(4,'Uniforms','General','30 sets',4,'2025-03-20',500,'low stock'),
(5,'Laundry Detergent','Cleaning','80 packs',5,'2025-04-01',120,'available'),
(6,'Cooking Oil','Food','100 liters',6,'2025-04-18',90,'available'),
(7,'Bedsheets','Linen','40 units',7,'2025-05-02',300,'available'),
(8,'Spa Oils','Spa','60 bottles',8,'2025-05-15',400,'available'),
(9,'Vegetables','Food','150 kg',9,'2025-06-01',50,'low stock'),
(10,'Cleaning Mops','Cleaning','25 units',10,'2025-06-12',200,'available'),
(11,'Pillows','Linen','35 units',11,'2025-07-05',250,'available'),
(12,'Tea Packets','Food','120 packs',12,'2025-07-20',80,'available'),
(13,'Hand Sanitizers','General','60 bottles',13,'2025-08-01',100,'available'),
(14,'Spa Candles','Spa','40 units',14,'2025-08-18',350,'available'),
(15,'Milk Cartons','Food','200 liters',15,'2025-09-02',60,'available'),
(16,'Vacuum Cleaners','Cleaning','10 units',16,'2025-09-15',3000,'low stock'),
(17,'Curtains','Linen','20 units',17,'2025-10-01',600,'available'),
(18,'Fruit Baskets','Food','50 kg',18,'2025-10-20',100,'available'),
(19,'Soap Bars','General','150 units',19,'2025-11-05',40,'available'),
(20,'Spa Robes','Spa','25 units',20,'2025-11-22',500,'available'),
(21,'Sugar Bags','Food','100 kg',21,'2025-12-01',70,'available'),
(22,'Cleaning Gloves','Cleaning','60 pairs',22,'2025-12-15',50,'available'),
(23,'Blankets','Linen','30 units',23,'2026-01-05',400,'available'),
(24,'Coffee Powder','Food','80 packs',24,'2026-01-20',120,'available'),
(25,'Face Masks','General','100 units',25,'2026-02-01',20,'available'),
(26,'Essential Oils','Spa','50 bottles',26,'2026-02-15',450,'available'),
(27,'Flour Bags','Food','150 kg',27,'2026-03-01',55,'available'),
(28,'Cleaning Sprays','Cleaning','70 bottles',28,'2026-03-18',150,'available'),
(29,'Tablecloths','Linen','25 units',29,'2026-04-01',350,'low stock'),
(30,'Juice Bottles','Food','100 liters',30,'2026-04-15',90,'available'),
(31,'Hand Towels','Linen','60 units',31,'2026-05-01',180,'available'),
(32,'Rice Flour','Food','120 kg',32,'2026-05-20',65,'available'),
(33,'Spa Stones','Spa','20 sets',33,'2026-06-01',600,'available'),
(34,'Cleaning Buckets','Cleaning','30 units',34,'2026-06-15',250,'available'),
(35,'Bedsheets','Linen','50 units',35,'2026-07-01',320,'available'),
(36,'Vegetables','Food','180 kg',36,'2026-07-20',55,'available'),
(37,'Spa Creams','Spa','40 jars',37,'2026-08-01',500,'available'),
(38,'Laundry Soap','Cleaning','90 bars',38,'2026-08-15',60,'available'),
(39,'Curtains','Linen','15 units',39,'2026-09-01',650,'low stock'),
(40,'Fruit Juice','Food','120 liters',40,'2026-09-20',95,'available'),
(41,'Hand Sanitizers','General','80 bottles',41,'2026-10-01',110,'available'),
(42,'Spa Oils','Spa','30 bottles',42,'2026-10-15',420,'available'),
(43,'Rice Bags','Food','200 kg',43,'2026-11-01',62,'available'),
(44,'Cleaning Cloths','Cleaning','100 units',44,'2026-11-20',40,'available'),
(45,'Blankets','Linen','40 units',45,'2026-12-01',450,'available'),
(46,'Milk Cartons','Food','150 liters',46,'2026-12-15',65,'available'),
(47,'Spa Robes','Spa','20 units',47,'2026-12-30',520,'available'),
(48,'Coffee Powder','Food','90 packs',48,'2026-01-10',125,'available'),
(49,'Bedsheets','Linen','35 units',49,'2026-01-25',310,'available'),
(50,'Cleaning Sprays','Cleaning','60 bottles',50,'2026-02-05',160,'available');

select * from Inventory;

INSERT INTO Feedback (feedback_id, customer_id, reservation_id, rating, comments, feedback_date, staff_responsible, response) VALUES
(1,1,1,'5','Excellent stay','2026-01-07','Manager','Thank you'),
(2,2,2,'3','Room was small','2026-01-12','Receptionist','Apologies'),
(3,3,3,'4','Good service','2026-01-18','Housekeeping','Thank you'),
(4,4,4,'5','Loved the view','2026-01-22','Manager','Thank you'),
(5,5,5,'2','Food not great','2026-01-28','Receptionist','Apologies'),
(6,6,6,'4','Comfortable room','2026-02-03','Housekeeping','Resolved'),
(7,7,7,'5','Quick check-in','2026-02-06','Receptionist','Thank you'),
(8,8,8,'3','Laundry delayed','2026-02-10','Housekeeping','Apologies'),
(9,9,9,'5','Amazing suite','2026-02-15','Manager','Thank you'),
(10,10,10,'4','Nice balcony','2026-02-20','Receptionist','Thank you'),
(11,11,11,'2','Pool not clean','2026-02-25','Housekeeping','Apologies'),
(12,12,12,'5','Presidential suite was perfect','2026-03-02','Manager','Thank you'),
(13,13,13,'4','Desk was useful','2026-03-07','Receptionist','Thank you'),
(14,14,14,'3','Sofa was old','2026-03-12','Housekeeping','Resolved'),
(15,15,15,'5','Jacuzzi was great','2026-03-18','Manager','Thank you'),
(16,16,16,'2','Elevator noise','2026-03-21','Receptionist','Apologies'),
(17,17,17,'4','Smart TV helpful','2026-03-27','Housekeeping','Thank you'),
(18,18,18,'5','Royal suite amazing','2026-04-02','Manager','Thank you'),
(19,19,19,'4','Garden view nice','2026-04-07','Receptionist','Thank you'),
(20,20,20,'3','Balcony dirty','2026-04-13','Housekeeping','Apologies'),
(21,21,21,'5','Private bar excellent','2026-04-18','Manager','Thank you'),
(22,22,22,'4','Lighting modern','2026-04-22','Receptionist','Thank you'),
(23,23,23,'2','Workspace small','2026-04-27','Housekeeping','Apologies'),
(24,24,24,'5','Terrace suite lovely','2026-05-03','Manager','Thank you'),
(25,25,25,'3','Wardrobe broken','2026-05-07','Receptionist','Resolved'),
(26,26,26,'4','Minibar useful','2026-05-12','Housekeeping','Thank you'),
(27,27,27,'5','Grand suite piano wow','2026-05-18','Manager','Thank you'),
(28,28,28,'4','Smart lock handy','2026-05-22','Receptionist','Thank you'),
(29,29,29,'2','Chair uncomfortable','2026-05-27','Housekeeping','Apologies'),
(30,30,30,'5','Rooftop view stunning','2026-06-02','Manager','Thank you'),
(31,31,31,'4','Soundproofing worked','2026-06-07','Receptionist','Thank you'),
(32,32,32,'3','Bed too hard','2026-06-13','Housekeeping','Apologies'),
(33,33,33,'5','Office suite excellent','2026-06-18','Manager','Thank you'),
(34,34,34,'2','Lamp broken','2026-06-21','Receptionist','Resolved'),
(35,35,35,'4','Balcony nice','2026-06-27','Housekeeping','Thank you'),
(36,36,36,'5','Private pool amazing','2026-07-03','Manager','Thank you'),
(37,37,37,'4','Furniture modern','2026-07-07','Receptionist','Thank you'),
(38,38,38,'3','Sofa bed uncomfortable','2026-07-12','Housekeeping','Apologies'),
(39,39,39,'5','Bar counter great','2026-07-18','Manager','Thank you'),
(40,40,40,'4','Smart TV nice','2026-07-22','Receptionist','Thank you'),
(41,41,41,'2','Balcony dirty','2026-07-27','Housekeeping','Apologies'),
(42,42,42,'5','Library suite excellent','2026-08-02','Manager','Thank you'),
(43,43,43,'3','Desk small','2026-08-07','Receptionist','Resolved'),
(44,44,44,'4','Decor modern','2026-08-12','Housekeeping','Thank you'),
(45,45,45,'5','Lounge presidential','2026-08-18','Manager','Thank you'),
(46,46,46,'4','Garden view nice','2026-08-22','Receptionist','Thank you'),
(47,47,47,'2','Workspace cramped','2026-08-27','Housekeeping','Apologies'),
(48,48,48,'5','Jacuzzi luxury','2026-09-02','Manager','Thank you'),
(49,49,49,'3','Balcony small','2026-09-07','Receptionist','Resolved'),
(50,50,50,'5','Lounge access excellent','2026-09-13','Housekeeping','Thank you');

select * from Feedback;

INSERT INTO Login_Accounts (account_id, username, password, role, created_date, last_login, status, remarks) VALUES
(1,'admin01','pass123','Admin','2024-01-10','2026-01-05','Active','Super admin'),
(2,'emp01','emp123','Employee','2024-02-15','2026-01-12','Active','Reception staff'),
(3,'cust01','cust123','Customer','2024-03-05','2026-01-18','Inactive','Regular user'),
(4,'admin02','secure456','Admin','2024-03-20','2026-01-22','Active','System admin'),
(5,'emp02','emp456','Employee','2024-04-01','2026-01-28','Inactive','Housekeeping'),
(6,'cust02','cust456','Customer','2024-04-18','2026-02-03','Active','Verified'),
(7,'admin03','admin789','Admin','2024-05-02','2026-02-06','Active','Database admin'),
(8,'emp03','emp789','Employee','2024-05-15','2026-02-10','Inactive','Reception staff'),
(9,'cust03','cust789','Customer','2024-06-01','2026-02-15','Active','Regular user'),
(10,'admin04','admin321','Admin','2024-06-12','2026-02-20','Active','System admin'),
(11,'emp04','emp321','Employee','2024-07-05','2026-02-25','Inactive','Housekeeping'),
(12,'cust04','cust321','Customer','2024-07-20','2026-03-02','Active','Verified'),
(13,'admin05','admin654','Admin','2024-08-01','2026-03-07','Active','Super admin'),
(14,'emp05','emp654','Employee','2024-08-18','2026-03-12','Inactive','Reception staff'),
(15,'cust05','cust654','Customer','2024-09-02','2026-03-18','Active','Regular user'),
(16,'admin06','admin987','Admin','2024-09-15','2026-03-21','Active','System admin'),
(17,'emp06','emp987','Employee','2024-10-01','2026-03-27','Inactive','Housekeeping'),
(18,'cust06','cust987','Customer','2024-10-20','2026-04-02','Active','Verified'),
(19,'admin07','admin111','Admin','2024-11-05','2026-04-07','Active','Database admin'),
(20,'emp07','emp111','Employee','2024-11-22','2026-04-13','Inactive','Reception staff'),
(21,'cust07','cust111','Customer','2024-12-01','2026-04-18','Active','Regular user'),
(22,'admin08','admin222','Admin','2024-12-15','2026-04-22','Active','System admin'),
(23,'emp08','emp222','Employee','2025-01-05','2026-04-27','Inactive','Housekeeping'),
(24,'cust08','cust222','Customer','2025-01-20','2026-05-03','Active','Verified'),
(25,'admin09','admin333','Admin','2025-02-01','2026-05-07','Active','Super admin'),
(26,'emp09','emp333','Employee','2025-02-15','2026-05-12','Inactive','Reception staff'),
(27,'cust09','cust333','Customer','2025-03-01','2026-05-18','Active','Regular user'),
(28,'admin10','admin444','Admin','2025-03-20','2026-05-22','Active','System admin'),
(29,'emp10','emp444','Employee','2025-04-01','2026-05-27','Inactive','Housekeeping'),
(30,'cust10','cust444','Customer','2025-04-18','2026-06-02','Active','Verified'),
(31,'admin11','admin555','Admin','2025-05-02','2026-06-07','Active','Database admin'),
(32,'emp11','emp555','Employee','2025-05-15','2026-06-13','Inactive','Reception staff'),
(33,'cust11','cust555','Customer','2025-06-01','2026-06-18','Active','Regular user'),
(34,'admin12','admin666','Admin','2025-06-12','2026-06-21','Active','System admin'),
(35,'emp12','emp666','Employee','2025-07-05','2026-06-27','Inactive','Housekeeping'),
(36,'cust12','cust666','Customer','2025-07-20','2026-07-03','Active','Verified'),
(37,'admin13','admin777','Admin','2025-08-01','2026-07-07','Active','Super admin'),
(38,'emp13','emp777','Employee','2025-08-18','2026-07-12','Inactive','Reception staff'),
(39,'cust13','cust777','Customer','2025-09-02','2026-07-18','Active','Regular user'),
(40,'admin14','admin888','Admin','2025-09-15','2026-07-22','Active','System admin'),
(41,'emp14','emp888','Employee','2025-10-01','2026-07-27','Inactive','Housekeeping'),
(42,'cust14','cust888','Customer','2025-10-20','2026-08-02','Active','Verified'),
(43,'admin15','admin999','Admin','2025-11-05','2026-08-07','Active','Database admin'),
(44,'emp15','emp999','Employee','2025-11-22','2026-08-12','Inactive','Reception staff'),
(45,'cust15','cust999','Customer','2025-12-01','2026-08-18','Active','Regular user'),
(46,'admin16','admin000','Admin','2025-12-15','2026-08-22','Active','System admin'),
(47,'emp16','emp000','Employee','2026-01-05','2026-08-27','Inactive','Housekeeping'),
(48,'cust16','cust000','Customer','2026-01-20','2026-09-02','Active','Verified'),
(49,'admin17','adminabc','Admin','2026-02-01','2026-09-07','Active','Super admin'),
(50,'emp17','empabc','Employee','2026-02-15','2026-09-13','Inactive','Reception staff');

select * from Login_Accounts;

 -- sql query 
 
  -- select 
  SELECT * FROM customers;
  
   -- specific coloumns 
   SELECT first_name, city FROM customers;
   
    -- where clause
   SELECT * FROM rooms WHERE room_type = 'Suite';
   
    -- and operator
    SELECT *FROM rooms WHERE room_type='Double' AND status='available';
    
     -- or operator
	SELECT * FROM payments WHERE payment_method='upi' OR payment_method='card';
     
	-- not operator 
	SELECT * FROM reservation WHERE status <> 'cancelled';
      
	-- distinct 
	SELECT DISTINCT city FROM customers;
    
    -- like 
	SELECT * FROM customers WHERE first_name LIKE 'A%';
    
	-- between 
	SELECT * FROM rooms WHERE price_per_night BETWEEN 2000 AND 5000;
    
    -- in operator 
    SELECT * FROM customers WHERE city IN ('Chennai','Bangalore');
    
	-- limit 
    SELECT * FROM customers LIMIT 5; 
    
	-- order by 
	SELECT * FROM rooms ORDER BY price_per_night DESC;
    
	-- count
    SELECT COUNT(*) AS Total_Customers FROM customers;
    
    -- sum
    SELECT SUM(amount) AS Total_Payment FROM payments;
    
    -- avg 
    SELECT AVG(price_per_night) AS Avg_Room_Price FROM rooms;
    
    -- max
    SELECT MAX(salary) AS Highest_Salary FROM employees;
    
    -- min
    SELECT MIN(price_per_night) AS Lowest_Price FROM rooms;
    
    -- group by
    SELECT city, COUNT(*) AS Total_Customers FROM customers GROUP BY city;
    
    -- having 
    SELECT city, COUNT(*) AS Total_Customers FROM customers GROUP BY city HAVING COUNT(*) > 5;
    
    -- inner join
    SELECT c.first_name, r.room_id, r.status
    FROM customers c
    INNER JOIN reservation rs
    ON c.customer_id = rs.customer_id
    INNER JOIN rooms r
    ON rs.room_id = r.room_id;
    
    -- left join
    SELECT c.first_name, rs.reservation_id
    FROM customers c
    LEFT JOIN reservation rs
    ON c.customer_id = rs.customer_id;
    
    -- right join 
    SELECT c.first_name, rs.reservation_id
    FROM customers c
    RIGHT JOIN reservation rs
    ON c.customer_id = rs.customer_id;
    
    -- cross join 
    SELECT c.first_name, r.room_type
    FROM customers c
    CROSS JOIN rooms r;
    
    -- self join 
    SELECT e1.first_name, e2.first_name
    FROM employees e1
    JOIN employees e2
    ON e1.role = e2.role
    AND e1.employee_id <> e2.employee_id;
    
    -- subquery single row
    SELECT * FROM employees WHERE salary >
    (
    SELECT AVG(salary)
    FROM employees
    );
    
    -- correlated subquery
    SELECT * FROM rooms r WHERE price_per_night >
    (
    SELECT AVG(price_per_night)
    FROM rooms
    WHERE room_type = r.room_type
    );
    
    -- union 
    SELECT city FROM customers
    UNION 
    SELECT city FROM suppliers;
    
    -- union all 
    SELECT city FROM customers
    UNION ALL
    SELECT city FROM suppliers;
    
    -- date function 
    SELECT reservation_id, DATEDIFF(check_out_date, check_in_date) AS Total_Days FROM reservation;
    
    -- if null()
    SELECT IFNULL(response,'No Response') FROM feedback;
    
    -- windows function - row number 
    SELECT first_name, salary, ROW_NUMBER() OVER(ORDER BY salary DESC) AS Row_Num FROM employees;
    
    -- window function - rank
    SELECT first_name, salary, RANK() OVER(ORDER BY salary DESC) AS Salary_Rank FROM employees;
    
    -- lead 
	SELECT employee_id, salary, LEAD(salary) OVER(ORDER BY salary) AS Next_Salary FROM employees;
    
    -- lag
    SELECT employee_id, salary, LAG(salary) OVER(ORDER BY salary) AS Previous_Salary FROM employees;
    

   
 -- selecting data 
 SELECT first_name, city FROM customers;
 
 -- filtering data 
 SELECT * FROM rooms WHERE room_type='Suite';
 
-- offset
SELECT * FROM customers LIMIT 5 OFFSET 5;

-- null
SELECT * FROM feedback WHERE response IS NULL;

-- if null
SELECT IFNULL(response,'No Response') FROM feedback;

-- is null
SELECT * FROM feedback WHERE response IS NULL;

-- views 
CREATE VIEW customer_booking_view AS
SELECT c.first_name,
       r.room_id,
       r.status
FROM customers c
JOIN reservation rs
ON c.customer_id = rs.customer_id
JOIN rooms r
ON rs.room_id = r.room_id;

-- use view 
SELECT * FROM customer_booking_view;

-- store procedure 

--  create 
DELIMITER //

CREATE PROCEDURE GetCustomers()
BEGIN
   SELECT * FROM customers;
END //

DELIMITER ;

-- execute
CALL GetCustomers();

-- trigger 

-- create function 
CREATE TABLE customer_log
(
 log_id INT AUTO_INCREMENT PRIMARY KEY,
 customer_name VARCHAR(100)
);

-- trigger function 
DELIMITER //

CREATE TRIGGER customer_insert
AFTER INSERT
ON customers
FOR EACH ROW
BEGIN
 INSERT INTO customer_log(customer_name)
 VALUES(NEW.first_name);
END //

DELIMITER ;


-- filtering 
SELECT * FROM customers WHERE city='Chennai'; 

-- customer table 
DESC customers;

-- not null violation 
ALTER TABLE customers MODIFY first_name VARCHAR(100) NOT NULL;

-- alter table 
ALTER TABLE customers ADD gender VARCHAR(20);

-- alter table and modify column 
ALTER TABLE customers MODIFY city VARCHAR(100);

-- alter table drop column 
ALTER TABLE customers DROP COLUMN gender;

-- count column values 
SELECT COUNT(email) FROM customers;

-- count all rows
SELECT COUNT(*) FROM customers;

-- exsits 
SELECT *
FROM customers c
WHERE EXISTS
(
SELECT 1
FROM reservation r
WHERE c.customer_id=r.customer_id
);

-- not exsits 
SELECT *
FROM customers c
WHERE NOT EXISTS
(
SELECT 1
FROM reservation r
WHERE c.customer_id=r.customer_id
);

-- any 
SELECT *
FROM rooms
WHERE price_per_night > ANY
(
SELECT price_per_night
FROM rooms
WHERE room_type='Single'
);

-- all 
SELECT *
FROM rooms
WHERE price_per_night > ALL
(
SELECT price_per_night
FROM rooms
WHERE room_type='Single'
);

-- having with aggregate 
SELECT city,
COUNT(*) AS Total_Customers
FROM customers
GROUP BY city
HAVING COUNT(*) > 2;

-- customer booking details 
SELECT c.first_name,
r.reservation_id,
rm.room_type
FROM customers c
INNER JOIN reservation r
ON c.customer_id=r.customer_id
INNER JOIN rooms rm
ON r.room_id=rm.room_id;

 -- highest pat employee 
 SELECT *
FROM employees
WHERE salary=
(
SELECT MAX(salary)
FROM employees
);


-- update table 
UPDATE customers SET city='Mumbai' WHERE customer_id=1;
    
-- delete table 
DELETE FROM feedback WHERE feedback_id=50;
   
-- turncate 
TRUNCATE TABLE feedback;
   
-- drop 
DROP TABLE feedback;
   
-- commit 
COMMIT;
   
-- rollback 
ROLLBACK;
-- -------------------------------