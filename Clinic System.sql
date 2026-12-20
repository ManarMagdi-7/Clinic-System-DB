CREATE TABLE PATIENTS (
patient_id number generated as identity PRIMARY KEY,
full_name varchar2(200) not null,
phone varchar2(11) unique not null,
date_of_birth date not null
);

CREATE TABLE DOCTORS (
doctor_id number generated as identity PRIMARY KEY,
full_name varchar2(200) not null,
speciality varchar2(200) not null,
fees number(8,2) check (fees >= 0)
);

CREATE TABLE APPOINTMENTS (
appt_id number generated as identity PRIMARY KEY,
patient_id number not null,
doctor_id number not null,
appt_date timestamp not null,
status varchar2(50) default 'SCHEDULED' check (status IN ('SCHEDULED', 'COMPLETED', 'CANCELLED')),

CONSTRAINT fk_patient
FOREIGN KEY (patient_id)
REFERENCES patients(patient_id),

CONSTRAINT fk_doctor
FOREIGN KEY (doctor_id)
REFERENCES doctors(doctor_id)
);

CREATE TABLE PRESCRIPTIONS (
prescript_id number generated as identity PRIMARY KEY,
appt_id number unique not null,
med_name varchar2(200) not null,
dosage varchar2(200) not null,
notes varchar2(200),

CONSTRAINT fk_appt
FOREIGN KEY (appt_id)
REFERENCES APPOINTMENTS(appt_id)
);
-- Patients data
INSERT INTO PATIENTS (full_name, phone, date_of_birth) VALUES ('Mohamed Ali', '01234567890', DATE '1977-12-10');
INSERT INTO PATIENTS (full_name, phone, date_of_birth) VALUES ('Walaa Ahmed', '01231167890', DATE '1990-10-10');
INSERT INTO PATIENTS (full_name, phone, date_of_birth) VALUES ('Mona Hassan', '01278567890', DATE '2001-2-8');

-- Doctors data
INSERT INTO doctors (full_name, speciality, fees) VALUES ('Ahmed Eldeep', 'Cardiology', 500);
INSERT INTO doctors (full_name, speciality, fees) VALUES ('Emad Dahshour', 'pediatrician', 750);
INSERT INTO doctors (full_name, speciality, fees) VALUES ('Ola Mores', 'Neurology', 1500);

-- Appointments data
INSERT INTO Appointments (patient_id, doctor_id, appt_date, status) VALUES (4, 1, TIMESTAMP '2026-12-27 11:00:00', 'CANCELLED');
INSERT INTO Appointments (patient_id, doctor_id, appt_date, status) VALUES (5, 3, TIMESTAMP '2026-12-20 08:30:00', 'SCHEDULED');
INSERT INTO Appointments (patient_id, doctor_id, appt_date, status) VALUES (6, 2, TIMESTAMP '2026-9-11 10:30:00', 'COMPLETED');

-- Prescriptions data 
INSERT INTO PRESCRIPTIONS (appt_id, med_name, dosage, notes) VALUES (9, 'COLD AND FLU', 'TWICE A DAY', 'DRINK A LOT OF WATER');
INSERT INTO PRESCRIPTIONS (appt_id, med_name, dosage, notes) VALUES (12, 'MINIOREAL', 'ONCE IN THE MORNING', 'SHOULD GET BLOOD SUGAR TESTED');
INSERT INTO PRESCRIPTIONS (appt_id, med_name, dosage) VALUES (15, 'SOCIABEEL', 'ONCE BEFORE SLEEP');
INSERT INTO PRESCRIPTIONS (appt_id, med_name, dosage) VALUES (20, 'LAMINOLIAL', 'THREE TIMES A DAY');
INSERT INTO PRESCRIPTIONS (appt_id, med_name, dosage) VALUES (22, 'LONDARIAL', 'TWICE A DAY');
INSERT INTO PRESCRIPTIONS (appt_id, med_name, dosage) VALUES (41, 'COLD AND FLU', 'TWICE A DAY');
INSERT INTO PRESCRIPTIONS (appt_id, med_name, dosage) VALUES (43, 'COLD AND FLU', 'TWICE A DAY');
INSERT INTO PRESCRIPTIONS (appt_id, med_name, dosage) VALUES (44, 'COLD AND FLU', 'TWICE A DAY');
COMMIT;
