# Lab 01 – Sample answers

```sql
SELECT * FROM Students;
SELECT * FROM Students WHERE Department = 'AI & DS';
SELECT * FROM Students WHERE Age BETWEEN 20 AND 22;
SELECT * FROM Students WHERE Department IN ('CSE', 'ECE');
SELECT * FROM Students WHERE FullName LIKE 'R%';
UPDATE Students SET Department = 'CSE' WHERE FullName = 'Arun';
DELETE FROM Students WHERE FullName = 'Meena';
```
