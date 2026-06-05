create database placement_management;
use placement_management;
create table students(
student_id int primary key,
student_name varchar(200),
department varchar(200),
cgpa decimal(3,2)
);

create table companies(
company_id int primary key,
company_name varchar(100),
package_lpa decimal(5,2)
);
select*from companies;
select*from students;

create table applications(
application_id int primary key,
student_id int,
company_id int,
status varchar(20),
foreign key(student_id) references  students(student_id),
foreign key(company_id) references companies(company_id)
);

create table Offers (
    offer_id int primary key,
    student_id int,
    company_id int,
    offer_date date,
    foreign key (student_id) references Students(student_id),
    foreign key (company_id) references Companies(company_id)
);

INSERT INTO Students VALUES
(101,'Arun Kumar','CSE',8.5),
(102,'Priya S','IT',9.1),
(103,'Rahul R','ECE',7.8),
(104,'Divya K','CSE',8.9),
(105,'Vignesh M','EEE',7.5),
(106,'Nisha P','IT',8.7),
(107,'Karthik B','CSE',9.2),
(108,'Keerthana R','ECE',8.3),
(109,'Harish V','MECH',7.9),
(110,'Sanjana T','IT',9.0);
select*from students;

INSERT INTO Companies VALUES
(1,'TCS',3.6),
(2,'Infosys',4.0),
(3,'Wipro',3.8),
(4,'Accenture',4.5),
(5,'Zoho',7.0);
select*from companies;

INSERT INTO Applications VALUES
(1001,101,1,'Selected'),
(1002,102,5,'Selected'),
(1003,103,2,'Rejected'),
(1004,104,4,'Selected'),
(1005,105,3,'Pending'),
(1006,106,2,'Selected'),
(1007,107,5,'Selected'),
(1008,108,1,'Rejected'),
(1009,109,3,'Pending'),
(1010,110,4,'Selected');
select*from applications;


INSERT INTO Offers VALUES
(1,101,1,'2026-04-10'),
(2,102,5,'2026-04-15'),
(3,104,4,'2026-04-18'),
(4,106,2,'2026-04-20'),
(5,107,5,'2026-04-22'),
(6,110,4,'2026-04-25');
select*from offers;


SELECT s.student_name, c.company_name
FROM Students s
JOIN Offers o ON s.student_id = o.student_id
JOIN Companies c ON o.company_id = c.company_id;

SELECT MAX(package_lpa)
FROM Companies;

SELECT * FROM Students
WHERE cgpa > 8;

SELECT s.student_name, c.company_name
FROM Students s
JOIN Offers o ON s.student_id = o.student_id
JOIN Companies c ON o.company_id = c.company_id
WHERE c.company_name = 'Zoho';

SELECT COUNT(*) AS Total_Placed
FROM Offers;

SELECT * FROM placed_students;