create database task8
use task8

go

CREATE TABLE DOCTORS
(
  id INT identity primary key,
  [name] VARCHAR(20) ,
  email VARCHAR(20) ,
  speciality VARCHAR(20) ,
  yoexperience INT ,
  
);

CREATE TABLE PATIENTS
(
  UR INT identity primary key,
  age INT NOT NULL,
  address VARCHAR(20) ,
  name VARCHAR(20) ,
  medcare_card INT ,
  email VARCHAR(20) ,
  id INT NOT NULL,
  FOREIGN KEY (id) REFERENCES DOCTORS(id)
);

CREATE TABLE COMPANIES
(
  name VARCHAR(20) primary key NOT NULL,
  address VARCHAR(20) ,
  phone VARCHAR(11) ,
);

CREATE TABLE drugs
(
  tradename VARCHAR(20) primary key NOT NULL,
  drugstrength VARCHAR(20) ,
  name VARCHAR(20) ,
  FOREIGN KEY (name) REFERENCES COMPANIES(name)
);

CREATE TABLE prescript
(
  date DATE ,
  quantity INT NOT NULL,
  id INT NOT NULL,
  UR INT NOT NULL,
  tradename VARCHAR(20) NOT NULL,
  PRIMARY KEY (id, UR, tradename),
  FOREIGN KEY (id) REFERENCES DOCTORS(id),
  FOREIGN KEY (UR) REFERENCES PATIENTS(UR),
  FOREIGN KEY (tradename) REFERENCES drugs(tradename)
);

CREATE TABLE patientphone
(
  phone VARCHAR(11) NOT NULL,
  UR INT NOT NULL,
  PRIMARY KEY (UR, phone),
  FOREIGN KEY (UR) REFERENCES PATIENTS(UR)
);

CREATE TABLE doctorphone
(
  phone INT NOT NULL,
  id INT NOT NULL,
  PRIMARY KEY (id, phone),
  FOREIGN KEY (id) REFERENCES DOCTORS(id)
);


-- 1-SELECT: Retrieve all columns from the Doctor table.
select *
from DOCTORS

--2-ORDER BY: List patients in the Patient table in ascending order of their ages.
select *
from PATIENTS 
order by age

--3-OFFSET FETCH: Retrieve the first 10 patients from the Patient table, starting from the 5th record.
select *
from PATIENTS
order by age
offset 4 rows
fetch next 10 rows only

--4-SELECT TOP: Retrieve the top 5 doctors from the Doctor table.
select top 5 *
from DOCTORS

--5-SELECT DISTINCT: Get a list of unique address from the Patient table.

SELECT DISTINCT address
from PATIENTS

--6-WHERE: Retrieve patients from the Patient table who are aged 25.
select *
from PATIENTS 
where age =25

--7-NULL: Retrieve patients from the Patient table whose email is not provided.

select *
from PATIENTS 
where email =null 

--8-AND: Retrieve doctors from the Doctor table who have experience greater than 5 years and specialize in 'Cardiology'.
select *
from DOCTORS 
where yoexperience>5 and speciality='Cardiology'

--9-IN: Retrieve doctors from the Doctor table whose speciality is either 'Dermatology' or 'Oncology'.
select *
from DOCTORS 
where speciality in ('Dermatology' , 'Oncology')

--10-BETWEEN: Retrieve patients from the Patient table whose ages are between 18 and 30.
select *
from PATIENTS 
where age between 18 and 30

--11-LIKE: Retrieve doctors from the Doctor table whose names start with 'Dr.'.
select *
from DOCTORS 
where name like 'dr%'

--12-Column & Table Aliases: Select the name and email of doctors, aliasing them as 'DoctorName' and 'DoctorEmail'.
select name DoctorName , email DoctorEmail
from DOCTORS 

--13-Joins: Retrieve all prescriptions with corresponding patient names.
select  pr.date,pr.quantity ,name
from prescript pr
join PATIENTS pa
on pr.UR = pa.UR

--14-GROUP BY: Retrieve the count of patients grouped by their cities.
select address ,count (*) count
from PATIENTS
group by address

--15-HAVING: Retrieve cities with more than 3 patients.
SELECT  address,COUNT(*) AS patient_count
FROM PATIENTS
GROUP BY address
HAVING COUNT(*) > 3;

--16-EXISTS: Retrieve patients who have at least one prescription.
SELECT *
FROM PATIENTS p
WHERE EXISTS (
    SELECT 1
    FROM prescript pr
    WHERE pr.id = p.id
);

--17-UNION: Retrieve a combined list of doctors and patients.
SELECT name, 'Doctor' AS type
FROM DOCTORS

UNION

SELECT name, 'Patient' AS type
FROM PATIENTS

--18-INSERT: Insert a new doctor into the Doctor table.
insert into DOCTORS (name ,email ,speciality ,yoexperience)
values ('mohamed','mohamed@gmail.com' ,'Cardiology' ,9 )

--19-INSERT Multiple Rows: Insert multiple patients into the Patient table.
select * from PATIENTS
INSERT INTO PATIENTS ( age, address, name, medcare_card, email, id)
VALUES 

    ( 25, 'Alexandria', 'Sara Ahmed', 123, 'sara@email.com' ,1),
   --- ( 45, 'Geelong',    'Omar Khaled',  2343, 'omar@email.com'),
    --( 33, 'Cairo',      'Mona Samir',   4546, 'mona@email.com'),
    --( 28, 'Geelong',    'Karim Nasser',5677, 'karim@email.com'); 
   
--20-UPDATE: Update the phone number of a doctor.
update doctorphone
set phone = '0512345678'
where id = 1003;

--21-UPDATE JOIN: Update the city of patients who have a prescription from a specific doctor.
UPDATE PATIENTS
SET city = 'Cairo'
FROM PATIENTS p
JOIN prescript pr ON p.medcare_card = pr.tradename
JOIN DOCTORS d        ON pr.id  = d.id
WHERE d.id = 'D001';


--22-DELETE: Delete a patient from the Patient table.
delete from PATIENTS
where UR = 11

--23-Transaction: Insert a new doctor and a patient, ensuring both operations succeed or fail together.
BEGIN TRANSACTION;

    INSERT INTO DOCTORS (email , name, phone, speciality, yoexperience)
    VALUES ( 'lkjhggcvjh@kndbcb' ,'Dr. Ahmed Ali', '0512345678', 'Cardiology', 10);

    INSERT INTO PATIENTS (name,medcare_card , id,email ,city ,cities ,age ,address )
    VALUES ('dr sara' ,134 , 1003,'hdfqgkih@jfuh' ,'cairo' ,'fvdj' ,34 ,'idqugfiuyc');

COMMIT ;















