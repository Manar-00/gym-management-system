-- Gym Management System: sample data (fictional people and phone numbers)
USE Gym_management_system;

-- 1) MEMBER (10 records)
INSERT INTO MEMBER (FIRST_NAME, LAST_NAME, GENDER, BIRTH_DATE, AGE, JOIN_DATE)
VALUES
('John',    'Smith',   'Male',   '1995-03-10', 29, '2024-01-05'),
('Emma',    'Johnson', 'Female', '1998-07-22', 26, '2024-02-10'),
('Ali',     'Ahmed',   'Male',   '2000-11-05', 24, '2024-03-01'),
('Sara',    'Khan',    'Female', '1997-09-18', 27, '2024-01-20'),
('David',   'Lee',     'Male',   '1993-12-02', 31, '2023-12-15'),
('Fatima',  'Noor',    'Female', '2001-04-14', 23, '2024-04-01'),
('Omar',    'Hassan',  'Male',   '1999-02-27', 25, '2024-05-10'),
('Lina',    'Yusuf',   'Female', '2002-06-30', 22, '2024-03-18'),
('Michael', 'Brown',   'Male',   '1990-08-09', 34, '2023-11-10'),
('Noor',    'Ali',     'Female', '2003-01-25', 21, '2024-06-05');

-- 2) MEMBER_PHONE (multi-valued attribute)
INSERT INTO MEMBER_PHONE (MEMBER_ID, PHONE_NUMBER)
VALUES
(1, '0501111111'),
(1, '0552222222'),
(2, '0533333333'),
(3, '0544444444'),
(3, '0595555555'),
(4, '0506666666'),
(5, '0517777777'),
(6, '0528888888'),
(7, '0569999999'),
(8, '0570000000'),
(9, '0581234567'),
(10,'0597654321');

-- 3) PAYMENT (10 payments)
INSERT INTO Payment (Payment_ID, Payment_method, Date, Amount)
VALUES
(201, 'Card',       '2024-01-05', 300.00),
(202, 'Cash',       '2024-03-06', 800.00),
(203, 'Card',       '2024-02-10', 300.00),
(204, 'Electronic', '2024-03-01', 900.00),
(205, 'Cash',       '2024-01-20', 250.00),
(206, 'Card',       '2023-12-15', 700.00),
(207, 'Electronic', '2024-04-01', 400.00),
(208, 'Card',       '2024-05-10', 500.00),
(209, 'Cash',       '2024-03-18', 600.00),
(210, 'Electronic', '2023-11-10', 350.00);

-- 4) MEMBERSHIPS (12 membership records)
INSERT INTO Memberships (Membership_ID, Start_date, End_date, MEMBER_ID)
VALUES
(101, '2024-01-05', '2024-03-05', 1),
(102, '2024-03-06', '2024-06-05', 1),
(103, '2024-02-10', '2024-05-10', 2),
(104, '2024-03-01', '2024-06-01', 3),
(105, '2024-01-20', '2024-04-20', 4),
(106, '2023-12-15', '2024-03-15', 5),
(107, '2024-04-01', '2024-07-01', 6),
(108, '2024-05-10', '2024-08-10', 7),
(109, '2024-03-18', '2024-06-18', 8),
(110, '2023-11-10', '2024-02-10', 9),
(111, '2024-06-05', '2024-09-05', 10),
(112, '2024-06-02', '2024-09-02', 3);

-- 5) MEMBERSHIPS_PAYMENT (M:N between Membership & Payment)
INSERT INTO Memberships_Payment (Payment_ID, Membership_ID)
VALUES
(201, 101),
(202, 102),
(203, 103),
(204, 104),
(205, 105),
(206, 106),
(207, 107),
(208, 108),
(209, 109),
(210, 110),
(209, 111),
(204, 112);

-- 6) Mplan (Membership plan type)
INSERT INTO Mplan (Plan_type, Membership_ID)
VALUES
('Monthly',   101),
('Quarterly', 102),
('Monthly',   103),
('Yearly',    104),
('Monthly',   105),
('Quarterly', 106),
('Monthly',   107),
('Monthly',   108),
('Quarterly', 109),
('Monthly',   110),
('Yearly',    111),
('Monthly',   112);

-- 7) State (Membership status)
INSERT INTO State (Status, Membership_ID)
VALUES
('Inactive', 101),
('Active',   102),
('Inactive', 103),
('Active',   104),
('Inactive', 105),
('Inactive', 106),
('Active',   107),
('Active',   108),
('Active',   109),
('Inactive', 110),
('Active',   111),
('Active',   112);

-- 8) TRAINER (10 trainers)
INSERT INTO TRAINER (FIRST_NAME, LAST_NAME, SPECIALIZATION, YEARS_OF_EXPERIENCE)
VALUES
('Ahmed', 'Saleh',   'Strength',        5),
('Mona',  'Ali',     'Cardio',          4),
('James', 'Wilson',  'Yoga',            7),
('Reem',  'Hassan',  'CrossFit',        3),
('Khalid','Omar',    'Strength',        8),
('Sara',  'Ahmed',   'Pilates',         2),
('Tom',   'Green',   'HIIT',            6),
('Aisha', 'Noor',    'Zumba',           4),
('Peter', 'Adams',   'Calisthenics',    5),
('Layla', 'Saad',    'General Fitness', 1);

-- 9) TRAINER_MEMBER (M:N between Trainer & Member)
INSERT INTO TRAINER_MEMBER (TRAINER_ID, MEMBER_ID)
VALUES
(1, 1),
(1, 2),
(2, 2),
(2, 3),
(3, 3),
(3, 4),
(4, 4),
(4, 5),
(5, 5),
(5, 6),
(6, 6),
(6, 7),
(7, 7),
(7, 8),
(8, 8),
(8, 9),
(9, 9),
(9, 10),
(10, 10),
(10, 1);

-- 10) WORKOUT_PLAN (10 plans)
-- AUTO_INCREMENT generates Plan_ID values
INSERT INTO Workout_plan (Goal, MEMBER_ID, TRAINER_ID)
VALUES
('Weight Loss',               1, 1),
('Muscle Building',           2, 2),
('General Fitness',           3, 3),
('Strength & Conditioning',   4, 4),
('Cardio Endurance',          5, 5),
('Flexibility & Mobility',    6, 6),
('Fat Loss & Toning',         7, 7),
('Athletic Performance',      8, 8),
('Rehab & Mobility',          9, 9),
('Beginner Full Body Fitness',10,10);

-- 11) EXERCISES (2 per plan = 20 records)
-- Assuming Plan_IDs generated as 1 to 10
INSERT INTO Exercises (Exercise_Name, Plan_ID)
VALUES
('Treadmill Running', 1),
('Cycling', 1),
('Bench Press', 2),
('Barbell Squat', 2),
('Jump Rope', 3),
('Push Ups', 3),
('Deadlift', 4),
('Lunges', 4),
('Elliptical', 5),
('Stair Climber', 5),
('Hamstring Stretch', 6),
('Hip Flexor Stretch', 6),
('Burpees', 7),
('Mountain Climbers', 7),
('Sprints', 8),
('Box Jumps', 8),
('Resistance Band Row', 9),
('Glute Bridge', 9),
('Bodyweight Squat', 10),
('Plank Hold', 10);

-- 12) TRAINING_DAY (2 per plan = 20 records)
INSERT INTO Training_day (Training_day, plan_ID)
VALUES
('Sunday',1),
('Tuesday', 1),
('Monday',  2),
('Wednesday', 2),
('Sunday', 3),
('Thursday', 3),
('Tuesday', 4),
('Thursday', 4),
('Saturday', 5),
('Monday', 5),
('Wednesday', 6),
('Saturday', 6),
('Sunday', 7),
('Wednesday', 7),
('Monday', 8),
('Friday', 8),
('Tuesday', 9),
('Thursday', 9),
('Wednesday', 10),
('Saturday', 10);
