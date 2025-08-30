-- Insert user jdoe into table
INSERT INTO users (username, firstName, lastName, age) VALUES ('jdoe', 'John', 'Doe', 35);

-- Insert users jdoe and asmith into table
INSERT INTO users (username, firstName, lastName, age) VALUES ('jdoe', 'John', 'Doe', 30), ('asmith', 'Alice', 'Smith', 44);

-- Inserts many additional users into table
INSERT INTO users (username, firstName, lastName, age)
VALUES
 ('asmith', 'Alice', 'Smith', 20),
 ('bdoe', 'Bob', 'Doe', 33),
 ('cjohnson', 'Charlie', 'Johnson', 41),
 ('dlee', 'David', 'Lee', 19),
 ('ejones', 'Eve', 'Jones', 30),
 ('fkim', 'Frank', 'Kim', 15),
 ('gwhite', 'Grace', 'White', 22),
 ('hwang', 'Henry', 'Wang', 19),
 ('ijones', 'Ivy', 'Jones', 50),
 ('jdoe', 'John', 'Doe', 65),
 ('klee', 'Kevin', 'Lee', 62),
 ('lchen', 'Linda', 'Chen', 24),
 ('mlee', 'Michael', 'Lee', 29),
 ('nkim', 'Nancy', 'Kim', 18),
 ('ojohnson', 'Oscar', 'Johnson', 40),
 ('pchen', 'Peter', 'Chen', 55),
 ('qwang', 'Quincy', 'Wang', 28),
 ('rjones', 'Rachel', 'Jones', 37),
 ('slee', 'Sam', 'Lee', 21),
 ('tkim', 'Tina', 'Kim', 26);
 
 -- View users table
 SELECT * FROM users;

-- Update jdoe user with name Jane Doe
UPDATE users SET firstName = 'Jane', lastName = 'Doe' WHERE username = 'jdoe';

-- Update all users with last name Doe to have first name Jane
UPDATE users SET firstName = 'Jane' WHERE lastName = 'Doe';

-- Delete all jdoe users
DELETE FROM users WHERE username = 'jdoe';

-- View users with last name Doe
SELECT firstName, lastName FROM users WHERE lastName = 'Doe';

-- View users table again
SELECT * FROM users;

-- View users named Jane Doe
SELECT * FROM users WHERE lastName = 'Doe' AND firstName = 'John';

-- View users with last name Doe or first name John
SELECT * FROM users WHERE lastName = 'Doe' OR firstName = 'John';

-- View users with last name Doe but not first name John
SELECT * FROM users WHERE lastName = 'Doe' AND NOT firstName = 'John';

-- View users with last name Doe and first name either John or Jane
SELECT * FROM users WHERE lastName = 'Doe' AND (firstName = 'John' OR firstName = 'Jane');

-- View first and last name with column names First and Last
SELECT firstName AS First, lastName AS Last FROM users;

-- View username and age in 10 years calculated by age + 10
SELECT username, age + 10 AS ageIn10Years FROM users;

-- View first and last name concatenated in column named fullName
SELECT concat(firstName, ' ', lastName) AS fullName FROM users;

-- View users table ordered by descending age
SELECT * FROM users ORDER BY age DESC;

-- View users table ordered by ascending last name, and then ascending first name for users with same last name
SELECT * FROM users ORDER BY lastName ASC, firstName ASC;

-- View first 5 rows in table
SELECT * FROM users LIMIT 5;

-- View users 6-10
SELECT * FROM users LIMIT 5 OFFSET 5;

-- View users 21-30 sorted by last name ascending
SELECT * FROM users ORDER BY lastName ASC LIMIT 10 OFFSET 20;