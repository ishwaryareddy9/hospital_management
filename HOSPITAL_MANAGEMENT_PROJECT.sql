create DATABASE  CITYMED_HOSPITAL;
USE  CITYMED_HOSPITAL;
CREATE TABLE DEPARTMENT(
DEPTID INT PRIMARY KEY ,
deptname VARCHAR( 200) ,
LOCATION VARCHAR (200) DEFAULT 'MAIN BULIDING');
DESC  DEPARTMENT;
INSERT INTO DEPARTMENT  VALUES
   ( 201,'Cardiology', 'Block A'),
(202,'Neurology', 'Block B'),
(203,'Orthopedics', 'Block C'),
(204,'Pediatrics', 'Block D');
INSERT INTO DEPARTMENT VALUES
    (205 ,'ONCOLOGY', 'Block E'),
(206,'DERMATOLOGY', 'Block F'),
(207,'GASTROENTEROLOGY', 'Block G'),
(208,'UROLOGY', 'Block H'),
(209,'PSYCHIATRY', 'Block I'),
(210,'OPHTHALMOLOGY', 'Block J'),
(211,'OTOLARYNGOLOGY', 'Block K'),
(212,'GENERAL SURGERY', 'Block L'),
(213,'ANESTHESILOGY', 'Block M'),
(214,'RADIOLOGY', 'Block N'),
(215,'PATHOLOGY', 'Block O'),
(216,'PHARMACY', 'Block P'),
(217,'PHYSICAL THERAPY', 'Block Q'),
(218,'BLOOD BANK', 'Block R'),
(219,'HOSPITAL ADMINISTRATION', 'Block S'),
(220,'MEDICAL RECORD DEPT', 'Block T'),
(221,'DIETARY&NUTRITION SERVICES', 'Block U'),
(222,'SECURITY SERVICES', 'Block V'),
(223,'NEPHROLOGY', 'Block W'),
(224,'PULMONOLOGY', 'Block X'),
(225,'ENDOCRINOLOGY', 'Block Y'),
(226,'RHENMATOLOGY', 'Block Z'),
(227,'GENERAL SURGERY', 'GENERAL BOLCK'),
(228,'EMERGENCY DEPT', 'EMERGENCY WARD'),
(229,'MORTUARY SERVICES', 'MORTUARY'),
(230,'GYNECOLOGY', 'LABOR WARD');
SELECT * FROM  DEPARTMENT ;



CREATE TABLE DOCTORS (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) DEFAULT 'General Physician',
    salary DECIMAL(10,2) NOT NULL,
    phone_number VARCHAR(15) UNIQUE,
    deptID INT NOT NULL,
    FOREIGN KEY (deptID) REFERENCES DEPARTMENT(deptID)
);
DESC DOCTORS;
 INSERT INTO DOCTORS  VALUES 
(301,'Dr. Arjun REDDY ', 'Cardiology', 120000, '9876543210', 201), 
(302,'Dr. SUDHARSHNA', 'Neurology', 95000, '9876543211', 202),
(303,'Dr. SINDHU', 'Orthopedics', 80000, '9876543212', 203),
(304,'Dr. SRIRAM', 'Oncologist', 70000, '9876543213', 204);
INSERT INTO DOCTORS VALUES
 (305,'Dr. KIRAN ', 'ONCOLOGY', 35000, '7989255266', 205), 
(306,'Dr. YASWANTH ', 'DERMATOLOGY', 25000, '8317571414', 206), 
(307,'Dr. ARUNA', 'GASTROENTEROLOGY', 19000, '8398975732', 207), 
(308,'Dr. VINOD REDDY ', 'UROLOGY', 28000, '7856743233', 208), 
(309,'Dr. KAMAKSHI  ', 'PSYCHIATRY', 45500, '9878654322', 209), 
(310,'Dr. SUBASHA ', 'OPHTHALMOLOGY', 32000, '9764257891', 210), 
(311,'Dr. SUDHA ', 'OTOLARYNGOLOGY', 24000, '9673513210', 211), 
(312,'Dr. SINDHU ', 'GENERAL SURGERY', 40000, '9381267453', 212), 
(313,'Dr. HEMA ', 'ANESTHESILOGY', 52000, '7843256789', 213), 
(314,'Dr. ABHILASH ', 'RADIOLOGY', 22000, '7898654439', 214), 
(315,'Dr. VARUN PRASAD REDDY  ', 'PATHOLOGY', 22000, '9806310077', 215), 
(316,'Dr. SATHVIKA ', 'PHARMACY', 32000, '9988477883', 216), 
(317,'Dr. ARVIND NAYAK ', 'PHYSICAL THERAPY', 72000, '9900453297', 217), 
(318,'Dr. PRAVEEN  ', 'BLOOD BANK', 52000, '9846573110', 218), 
(319,'Dr. VINAY KUMAR ', 'HOSPITAL ADMINISTRATION', 72000, '9012635432', 219), 
(320,'Dr. MANASA ', 'MEDICAL RECORD DEPT', 85000, '9053213460', 220), 
(321,'Dr. VARSHINI ', 'DIETARY&NUTRITION SERVICES', 95000, '6373549200', 221), 
(322,'Dr. MOHAN RAO ', 'SECURITY SERVICES', 19000, '6056943010', 222), 
(323,'Dr. SUBBALAKSHMI ', 'NEPHROLOGY', 12000, '7890456325', 223), 
(324,'Dr. RAJU', 'PULMONOLOGY', 60000, '6303019267', 224), 
(325,'Dr. JOYSHNA ', 'ENDOCRINOLOGY', 82000, '6625529787', 225), 
(326,'Dr. YAMUNA ', 'RHENMATOLOGY', 42000, '7631450939', 226), 
(327,'Dr. SRILATHA ', 'GENERAL SURGERY', 32000, '9051367930', 227), 
(328,'Dr. MANOJ ', 'EMERGENCY DEPT', 55000, '8648324560', 228), 
(329,'Dr. KRISHNA ', 'GYNECOLOGY', 65000, '8790795310', 229), 
(330,'Dr. TEJA ', ' OTHER', 70000, '9390541367', 230);
SELECT * FROM DOCTORS;

CREATE TABLE PATIENTS (
    patient_id INT PRIMARY KEY ,
    patient_name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    gender VARCHAR(10) NOT NULL,
    insurance_amount DECIMAL(10,2),
    admission_date DATE NOT NULL,
    discharge_date DATE,
    bill_amount DECIMAL(10,2) NOT NULL
);

INSERT INTO  PATIENTS VALUES  
   (401,'sravani',25,'female',2000,'2026-01-03','2026-01-05',5000),
   (402,'yash',15,'male',1000,'2025-12-25','2025-12-26',1000),
   (403,'chinmai',45,'female',3000,'2026-03-15','2026-03-20', 10000),
   (404,'venky',39,'male',1500,'2026-02-03','2026-02-04',1500);
   INSERT INTO  PATIENTS VALUES
	(405,'CHINMAI', 29,'female',500,'2026-01-01','2026-01-02',1000),
	(406,'JETT',10,'female', 500,'2026-02-04','2026-04-06',2000),
	(407,'sUTTON',15,'female', 2000,'2026-04-09','2026-04-13',5000),
     (408,'LEVI',35,'male',1550,'2026-05-12','2026-05-013',5000),
	(409,'ALAN',45,'male',450,'2026-01-05','2026-01-06',3000),
	(410,'WILLAM',34,'male',6000,'2026-01-04','2026-01-04',2000),
	(411,'JAKE',26,'male',2000,'2026-02-07','2026-02-09',6000),
    (412,'HEMA',31,'female',3000,'2026-07-08','2026-07-09',2500),
	(413,'SHAHINA',29,'female',2000,'2026-08-08','2026-08-09',2500),
	(414,'ANJALI',53,'female',3200,'2026-03-03','2026-03-04',1500),
	(415,'MANOJ',43,'male',2100,'2026-02-04','2026-02-05',3000),
	(416,'ASHU',45,'female',1000,'2026-03-19','2026-03-20',3200),
	(417,'sAM',60,'female',900,'2026-10-03','2026-10-05',1800),
	(418,'SMITH',43,'male',2300,'2026-11-04','2026-11-05',2100),
	(419,'JHN',14,'male',4200,'2026-12-03','2026-12-04',4200),
	(420,'JOSH',25,'male',1000,'2026-01-05','2026-01-09',8890),
	(421,'LEENA',35,'female',500,'2026-12-09','2026-12-14',9990),
    (422,'SUBBU',26,'male',1000,'2026-12-03','2026-12-05',5552),
	(423,'SHIVA',63,'male', 3000,'2026-08-15','2026-08-16',4320),
	(424,'KIRANMAI',22,'female', 1500 ,'2026-07-05','2026-07-08',8750),
	(425,'ARUNA',75,'female', 1200,'2026-11-04','2026-11-05',2340),
	(426,'VINAY',62,'MALE', 20000,'2026-06-28','2026-06-30',3533),
	(427,'SRINU',34,'MALE',2100,'2026-07-25','2026-07-28',9898),
	(428,'CHINNU',24,'female',1400,'2026-01-06','2026-01-07',3536),
	(429,'LAKSHIMI',42,'female',1100,'2026-10-09','2026-10-02',2397),
	(430,'SRAV',28,'female',100,'2026-12-12','2026-12-13',5377);
    SELECT * FROM PATIENTS;
    
   CREATE TABLE APPOINTMENTS (
    appointment_id INT PRIMARY KEY ,
    patient_id INT ,
    doctor_id INT ,
    appointment_date DATE NOT NULL,
    status VARCHAR(50) DEFAULT 'Scheduled',
    fee DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (patient_id) REFERENCES PATIENTS(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES DOCTORS(doctor_id)
);
INSERT INTO APPOINTMENTS (patient_id, doctor_id,appointment_id, appointment_date, status, fee) VALUES
(401,301,501, '2026-05-02', 'Completed', 1500),
(402, 302,502, '2026-05-11', 'Cancelled', 2000),
(403, 303,503, '2026-05-16', 'Scheduled', 2500),
(404, 304,504, '2026-05-17', 'hold', 2600);
select * from appointments;
INSERT INTO APPOINTMENTS (patient_id, doctor_id,appointment_id, appointment_date, status, fee) VALUES
(405,305,505,'2025-02-15', 'pending',0),
(406, 306,506, '2025-05-16', 'Scheduled', 2500),
(407, 307,507, '2026-12-16', 'cancelled', 0),
(408, 308,508, '2025-09-26', 'Scheduled', 1500),
(409, 309,509, '2026-02-16', 'completed', 3000),
(410, 310,510, '2026-05-06', 'pending',0 ),
(411, 311,511, '2026-05-16', 'pebding',0 ),
(412, 312,512, '2025-01-16', 'completed', 2500),
(413, 313,513, '2026-03-09', 'Scheduled', 1500),
(414, 314,514, '2026-06-12', 'Scheduled', 2000),
(415, 315,515, '2026-02-28', 'compleded', 1400),
(416, 316,516, '2025-04-14', 'pending',0 ),
(417, 317,517, '2026-08-12', 'completed', 1500),
(418, 318,518, '2025-09-10', 'commpleted', 3000),
(419, 319,519, '2026-06-19', 'Scheduled', 1500),
(420, 320,520, '2026-04-02', 'pending',0 ),
(421, 321,521, '2025-12-06', 'completed', 3500),
(422, 322,522, '2025-01-11', 'Scheduled', 2500),
(423, 323,523, '2026-05-12', 'Scheduled', 1500),
(424, 324,524, '2026-06-09', 'cancelled', 0),
(425, 325,525, '2026-03-10', 'Scheduled', 2100),
(426, 326,526, '2025-04-07', 'completed', 1200),
(427, 327,527, '2026-06-13', 'pending',0),
(428, 328,528, '2025-05-06', 'Scheduled', 1400),
(429, 329,529, '2025-12-14', 'completed', 2200),
(430, 330,530, '2026-02-09', 'cancelled', 0);
select * from appointments;

START TRANSACTION;
update doctors set salary=salary+5000 where doctor_id= 317;
savepoint salary_update;
delete from appointments where status='cancelled';
rollback to salary_update;
commit;

select d.DEPTNAME ,count(a.appointment_id) as count_appointments
from  appointments a
JOIN DOCTORS dr ON a.doctor_id = dr.doctor_id
JOIN DEPARTMENT d ON dr.deptid = d.deptid
GROUP BY d.deptname;

SELECT doctor_name, salary FROM DOCTORS ORDER BY salary DESC LIMIT 1;   -- highest salary


SELECT p.patient_name, a.appointment_date, a.status, d.doctor_name
FROM APPOINTMENTS a
JOIN PATIENTS p ON a.patient_id = p.patient_id
JOIN DOCTORS d ON a.doctor_id = d.doctor_id
WHERE p.patient_id = 409;
SELECT SUM(fee) AS totalrevenue FROM APPOINTMENTS WHERE status='Completed';






