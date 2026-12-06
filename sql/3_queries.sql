-- Gym Management System: example queries and views
USE Gym_management_system;

-- =========================================================
-- 1. Basic SELECT with filters
-- =========================================================

-- Q1. Memberships that were still running after 1 Jan 2024
SELECT Membership_ID, Start_date, End_date
FROM Memberships
WHERE End_date > '2024-01-01';

-- Q2. Card payments
SELECT Payment_ID, Amount, Date
FROM Payment
WHERE Payment_method = 'Card';

-- Q3. Members older than 30
SELECT MEMBER_ID, FIRST_NAME, LAST_NAME, AGE
FROM MEMBER
WHERE AGE > 30;

-- Q4. Strength trainers
SELECT TRAINER_ID, FIRST_NAME, LAST_NAME, SPECIALIZATION
FROM TRAINER
WHERE SPECIALIZATION = 'Strength';

-- Q5. Female members
SELECT MEMBER_ID, FIRST_NAME, LAST_NAME, GENDER, JOIN_DATE
FROM MEMBER
WHERE GENDER = 'Female';

-- Q6. Payments above 500
SELECT Payment_ID, Payment_method, Date, Amount
FROM Payment
WHERE Amount > 500;

-- Q7. Trainers with more than 5 years of experience
SELECT TRAINER_ID, FIRST_NAME, LAST_NAME, YEARS_OF_EXPERIENCE
FROM TRAINER
WHERE YEARS_OF_EXPERIENCE > 5;

-- Q8. Workout plans of member 1
SELECT Plan_ID, Goal
FROM Workout_plan
WHERE MEMBER_ID = 1;

-- =========================================================
-- 2. Aggregation (GROUP BY)
-- =========================================================

-- Q9. Total paid per membership
SELECT mp.Membership_ID, SUM(p.Amount) AS total_paid
FROM Memberships_Payment mp
JOIN Payment p ON mp.Payment_ID = p.Payment_ID
GROUP BY mp.Membership_ID;

-- Q10. Number of phone numbers per member
SELECT MEMBER_ID, COUNT(*) AS phone_count
FROM MEMBER_PHONE
GROUP BY MEMBER_ID;

-- Q11. Number of workout plans per trainer
SELECT TRAINER_ID, COUNT(*) AS total_plans
FROM Workout_plan
GROUP BY TRAINER_ID;

-- Q12. Average and total payment per payment method
SELECT Payment_method, AVG(Amount) AS avg_payment, SUM(Amount) AS total_amount
FROM Payment
GROUP BY Payment_method;

-- Q13. Number of memberships per member
SELECT MEMBER_ID, COUNT(*) AS total_memberships
FROM Memberships
GROUP BY MEMBER_ID;

-- Q14. Number of exercises per workout plan
SELECT Plan_ID, COUNT(*) AS total_exercises
FROM Exercises
GROUP BY Plan_ID;

-- =========================================================
-- 3. JOINs
-- =========================================================

-- Q15. Members with their memberships and phone numbers
SELECT ms.Membership_ID, m.FIRST_NAME, m.LAST_NAME, ph.PHONE_NUMBER
FROM Memberships ms
JOIN MEMBER m ON ms.MEMBER_ID = m.MEMBER_ID
JOIN MEMBER_PHONE ph ON m.MEMBER_ID = ph.MEMBER_ID;

-- Q16. Trainers and the members they supervise
SELECT t.TRAINER_ID, t.FIRST_NAME, tm.MEMBER_ID
FROM TRAINER t
JOIN TRAINER_MEMBER tm ON t.TRAINER_ID = tm.TRAINER_ID;

-- Q17. Workout plans with member and trainer names
SELECT wp.Plan_ID, wp.Goal,
       m.FIRST_NAME AS member_first_name, m.LAST_NAME AS member_last_name,
       t.FIRST_NAME AS trainer_first_name, t.LAST_NAME AS trainer_last_name
FROM Workout_plan wp
JOIN MEMBER m  ON wp.MEMBER_ID  = m.MEMBER_ID
JOIN TRAINER t ON wp.TRAINER_ID = t.TRAINER_ID;

-- Q18. Memberships with their payments (3 tables)
SELECT ms.Membership_ID, ms.MEMBER_ID, p.Payment_ID, p.Payment_method, p.Amount
FROM Memberships ms
JOIN Memberships_Payment mp ON ms.Membership_ID = mp.Membership_ID
JOIN Payment p ON mp.Payment_ID = p.Payment_ID;

-- =========================================================
-- 4. Subqueries
-- =========================================================

-- Q19. Members who made the largest payment
SELECT MEMBER_ID, FIRST_NAME, LAST_NAME
FROM MEMBER
WHERE MEMBER_ID IN (
    SELECT ms.MEMBER_ID
    FROM Memberships ms
    JOIN Memberships_Payment mp ON ms.Membership_ID = mp.Membership_ID
    JOIN Payment p ON mp.Payment_ID = p.Payment_ID
    WHERE p.Amount = (SELECT MAX(Amount) FROM Payment)
);

-- Q20. Trainers who supervise no members
SELECT TRAINER_ID, FIRST_NAME, LAST_NAME
FROM TRAINER
WHERE TRAINER_ID NOT IN (SELECT TRAINER_ID FROM TRAINER_MEMBER);

-- Q21. Members supervised by more than one trainer
SELECT MEMBER_ID, FIRST_NAME, LAST_NAME
FROM MEMBER
WHERE MEMBER_ID IN (
    SELECT MEMBER_ID FROM TRAINER_MEMBER
    GROUP BY MEMBER_ID
    HAVING COUNT(*) > 1
);

-- Q22. Members with more than one membership
SELECT MEMBER_ID, FIRST_NAME, LAST_NAME
FROM MEMBER
WHERE MEMBER_ID IN (
    SELECT MEMBER_ID FROM Memberships
    GROUP BY MEMBER_ID
    HAVING COUNT(*) > 1
);

-- Q23. Memberships paid more than 500 in total
SELECT ms.Membership_ID, ms.MEMBER_ID
FROM Memberships ms
WHERE ms.Membership_ID IN (
    SELECT mp.Membership_ID
    FROM Memberships_Payment mp
    JOIN Payment p ON mp.Payment_ID = p.Payment_ID
    GROUP BY mp.Membership_ID
    HAVING SUM(p.Amount) > 500
);

-- Q24. Members with no paid membership
SELECT MEMBER_ID, FIRST_NAME, LAST_NAME
FROM MEMBER
WHERE MEMBER_ID NOT IN (
    SELECT MEMBER_ID FROM Memberships
    WHERE Membership_ID IN (SELECT Membership_ID FROM Memberships_Payment)
);

-- Q25. Members supervised by trainer 1
SELECT MEMBER_ID, FIRST_NAME, LAST_NAME
FROM MEMBER
WHERE MEMBER_ID IN (SELECT MEMBER_ID FROM TRAINER_MEMBER WHERE TRAINER_ID = 1);

-- Q26. Members without a workout plan
SELECT MEMBER_ID, FIRST_NAME, LAST_NAME
FROM MEMBER
WHERE MEMBER_ID NOT IN (SELECT MEMBER_ID FROM Workout_plan);

-- =========================================================
-- 5. Views
-- =========================================================

-- V1. Each payment with the membership it pays for
CREATE OR REPLACE VIEW Payment_Summary AS
SELECT p.Payment_ID, p.Amount, mp.Membership_ID
FROM Payment p
JOIN Memberships_Payment mp ON p.Payment_ID = mp.Payment_ID;

-- V2. Number of workout plans per trainer (including trainers with none)
CREATE OR REPLACE VIEW Trainer_Plans AS
SELECT t.TRAINER_ID, t.FIRST_NAME, t.LAST_NAME, COUNT(wp.Plan_ID) AS total_plans
FROM TRAINER t
LEFT JOIN Workout_plan wp ON t.TRAINER_ID = wp.TRAINER_ID
GROUP BY t.TRAINER_ID, t.FIRST_NAME, t.LAST_NAME;

-- V3. Total paid per membership, with member names
CREATE OR REPLACE VIEW Membership_Payment_Summary AS
SELECT ms.Membership_ID, ms.MEMBER_ID, m.FIRST_NAME, m.LAST_NAME, SUM(p.Amount) AS total_paid
FROM Memberships ms
JOIN MEMBER m ON ms.MEMBER_ID = m.MEMBER_ID
JOIN Memberships_Payment mp ON ms.Membership_ID = mp.Membership_ID
JOIN Payment p ON mp.Payment_ID = p.Payment_ID
GROUP BY ms.Membership_ID, ms.MEMBER_ID, m.FIRST_NAME, m.LAST_NAME;

-- V4. Members with their trainers
CREATE OR REPLACE VIEW Member_Trainers AS
SELECT m.MEMBER_ID, m.FIRST_NAME, m.LAST_NAME,
       t.TRAINER_ID, t.FIRST_NAME AS trainer_fname, t.LAST_NAME AS trainer_lname
FROM MEMBER m
JOIN TRAINER_MEMBER tm ON m.MEMBER_ID = tm.MEMBER_ID
JOIN TRAINER t ON t.TRAINER_ID = tm.TRAINER_ID;

SELECT * FROM Payment_Summary;
SELECT * FROM Trainer_Plans;
SELECT * FROM Membership_Payment_Summary;
SELECT * FROM Member_Trainers;
