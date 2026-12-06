-- Gym Management System: schema (MySQL 8)
DROP DATABASE IF EXISTS Gym_management_system;
CREATE DATABASE Gym_management_system;
USE Gym_management_system;

-- Members of the gym
CREATE TABLE MEMBER (
    MEMBER_ID INT AUTO_INCREMENT PRIMARY KEY,
    FIRST_NAME VARCHAR(50) NOT NULL,
    LAST_NAME VARCHAR(50) NOT NULL,
    GENDER ENUM('Male', 'Female') NOT NULL,  
    BIRTH_DATE DATE NOT NULL,
    AGE INT NOT NULL,
    JOIN_DATE DATE NOT NULL,
    
    CONSTRAINT chk_age CHECK (AGE > 0)
);
-- Multi-valued attribute PHONE_NUMBER is stored in its own table
CREATE TABLE MEMBER_PHONE (
    PHONE_ID INT AUTO_INCREMENT PRIMARY KEY,
    MEMBER_ID INT NOT NULL,
    PHONE_NUMBER VARCHAR(20) NOT NULL,
    
    FOREIGN KEY (MEMBER_ID) REFERENCES MEMBER(MEMBER_ID)
        ON DELETE CASCADE
);

CREATE TABLE Payment (
    Payment_ID INT PRIMARY KEY NOT NULL,
    Payment_method VARCHAR(50),
    Date DATE,
    Amount DECIMAL(10, 2)
);

CREATE TABLE Memberships (
    Membership_ID INT PRIMARY KEY NOT NULL,
    Start_date DATE,
    End_date DATE,
    MEMBER_ID INT,
    FOREIGN KEY (MEMBER_ID) REFERENCES MEMBER(MEMBER_ID) ON DELETE CASCADE
);

CREATE TABLE Memberships_Payment (
    Payment_ID INT,
    Membership_ID INT,
    PRIMARY KEY (Payment_ID, Membership_ID),
    FOREIGN KEY (Payment_ID) REFERENCES Payment(Payment_ID),
    FOREIGN KEY (Membership_ID) REFERENCES Memberships(Membership_ID)
);


CREATE TABLE Mplan (
    Plan_type VARCHAR(50),
    Membership_ID INT,
    PRIMARY KEY (Plan_type, Membership_ID),
    FOREIGN KEY (Membership_ID) REFERENCES Memberships(Membership_ID) ON DELETE CASCADE
);

CREATE TABLE State (
    Status ENUM('Active', 'Inactive') NOT NULL, 
    Membership_ID INT,
    PRIMARY KEY (Status, Membership_ID),
    FOREIGN KEY (Membership_ID) REFERENCES Memberships(Membership_ID) ON DELETE CASCADE
);
ALTER TABLE State
    ALTER Status SET DEFAULT 'Active';

-- Stores trainer information and experience details.
CREATE TABLE TRAINER (
    TRAINER_ID INT AUTO_INCREMENT PRIMARY KEY,
    FIRST_NAME VARCHAR(50) NOT NULL,
    LAST_NAME VARCHAR(50) NOT NULL,
    SPECIALIZATION VARCHAR(50) NOT NULL,
    YEARS_OF_EXPERIENCE INT NOT NULL,
    CONSTRAINT chk_trainer_experience CHECK (YEARS_OF_EXPERIENCE >= 0)
);

-- Links trainers and members in a many-to-many relationship.
CREATE TABLE TRAINER_MEMBER (
    TRAINER_ID INT NOT NULL,
    MEMBER_ID INT NOT NULL,
    PRIMARY KEY (TRAINER_ID, MEMBER_ID),
    FOREIGN KEY (TRAINER_ID) REFERENCES TRAINER(TRAINER_ID) ON DELETE CASCADE,
    FOREIGN KEY (MEMBER_ID) REFERENCES MEMBER(MEMBER_ID) ON DELETE CASCADE
);

CREATE TABLE Workout_plan (
    Plan_ID INT AUTO_INCREMENT PRIMARY KEY,
    Goal VARCHAR(100) NOT NULL,
    MEMBER_ID INT NOT NULL,
    TRAINER_ID INT NOT NULL,

    FOREIGN KEY (MEMBER_ID) REFERENCES MEMBER(MEMBER_ID) ON DELETE CASCADE,
    FOREIGN KEY (TRAINER_ID) REFERENCES TRAINER(TRAINER_ID) ON DELETE CASCADE
);
CREATE TABLE Exercises (
    Exercise_Name VARCHAR(100) NOT NULL,
    Plan_ID INT NOT NULL,

    PRIMARY KEY (Exercise_Name, Plan_ID),
    FOREIGN KEY (Plan_ID) REFERENCES Workout_plan(Plan_ID) ON DELETE CASCADE
);
create table Training_day (
Training_day varchar(50) not null,
plan_ID int not null,

primary key (Training_day,plan_ID),
foreign key (plan_ID) references Workout_plan(Plan_ID) on delete cascade
);
