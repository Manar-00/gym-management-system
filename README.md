# 🏋️ Gym Management System (SQL Database)

![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-CC2927?style=flat-square&logo=databricks&logoColor=white)

A relational database for a gym: **members, memberships, payments, trainers and workout plans**. The project goes from the scenario and **ER diagram** to a normalized **relational schema**, a **MySQL implementation** with sample data, and **26 queries plus 4 views**.

## Scenario
- A **member** can hold several **memberships** over time. Each membership has a plan type (Monthly, Quarterly or Yearly) and a status (Active or Inactive).
- Memberships are paid through **payments** (card, cash or electronic).
- **Trainers** supervise members (many-to-many) and create **workout plans**. Each plan belongs to one member and lists its exercises and training days.
- Members can have several phone numbers.

## Design
### ER diagram
<p align="center"><img src="images/er_diagram.png" width="95%"/></p>

### Relational schema
<p align="center"><img src="images/relational_schema.png" width="95%"/></p>

**Mapping decisions**
- **Multi-valued attributes** become their own tables: phone numbers, plan type, status, exercises and training days.
- **Many-to-many relationships** get junction tables: `TRAINER_MEMBER` and `Memberships_Payment`.
- **Constraints:**
  - `CHECK (AGE > 0)` and `CHECK (YEARS_OF_EXPERIENCE >= 0)`.
  - `ENUM` for gender and status, with status defaulting to `'Active'`.
  - `ON DELETE CASCADE` on foreign keys, so deleting a member also removes their phones, memberships and plans.

## Database: 12 tables
| Area | Tables |
|---|---|
| Members | `MEMBER`, `MEMBER_PHONE` |
| Memberships and payments | `Memberships`, `Mplan`, `State`, `Payment`, `Memberships_Payment` |
| Training | `TRAINER`, `TRAINER_MEMBER`, `Workout_plan`, `Exercises`, `Training_day` |

## Example queries
[`sql/3_queries.sql`](sql/3_queries.sql) has 26 queries grouped by type: filters, aggregation, joins, subqueries and views.

**Average and total payment per method**
```sql
SELECT Payment_method, AVG(Amount) AS avg_payment, SUM(Amount) AS total_amount
FROM Payment
GROUP BY Payment_method;
```
| Payment_method | avg_payment | total_amount |
|---|---|---|
| Card | 450.00 | 1800.00 |
| Cash | 550.00 | 1650.00 |
| Electronic | 550.00 | 1650.00 |

**Members with more than one membership (subquery)**
```sql
SELECT MEMBER_ID, FIRST_NAME, LAST_NAME
FROM MEMBER
WHERE MEMBER_ID IN (
    SELECT MEMBER_ID FROM Memberships
    GROUP BY MEMBER_ID
    HAVING COUNT(*) > 1
);
```
| MEMBER_ID | FIRST_NAME | LAST_NAME |
|---|---|---|
| 1 | John | Smith |
| 3 | Ali | Ahmed |

**View: number of plans per trainer, including trainers with none (LEFT JOIN)**
```sql
CREATE OR REPLACE VIEW Trainer_Plans AS
SELECT t.TRAINER_ID, t.FIRST_NAME, t.LAST_NAME, COUNT(wp.Plan_ID) AS total_plans
FROM TRAINER t
LEFT JOIN Workout_plan wp ON t.TRAINER_ID = wp.TRAINER_ID
GROUP BY t.TRAINER_ID, t.FIRST_NAME, t.LAST_NAME;
```

## Repository structure
```
sql/
  1_schema.sql      Creates the database, 12 tables and constraints
  2_seed_data.sql   Sample data: 10 members, 12 memberships, 10 trainers, ...
  3_queries.sql     26 queries and 4 views
images/             ER diagram and relational schema
```

## How to run
Run the 3 files in order in MySQL 8 (Workbench, or the command line):
```bash
mysql -u root -p < sql/1_schema.sql
mysql -u root -p < sql/2_seed_data.sql
mysql -u root -p < sql/3_queries.sql
```
All three files were tested on MySQL 8.4. All names and phone numbers in the sample data are fictional.

## Design notes and possible improvements
- `AGE` is stored as a column, but it's a **derived attribute** (it can be computed from `BIRTH_DATE`). Calculating it in a view would keep it always correct.
- Plan type and status are modelled as multi-valued attributes in separate tables. Since each membership has exactly one of each, they could simply be columns of `Memberships`.
- In the sample data, one payment (204) is linked to two memberships, so a summary that adds up payments per member counts it twice.

## Team
Umm Al-Qura University, Database course project. **Manar Turki Ahmed** (relational schema design), Basmah Elsayed (system scenario), Dina Ali (system scenario), Danah Almaghamsi (ER diagram design). All four members implemented the database in MySQL and wrote queries.
