-----using student table
------insert null values in a table

SELECT * FROM students;

INSERT INTO students values(7, 'savii', 'pandit', '2013-11-26', 'savii.p@email.com', null, null);


----in a table while calculating max value that time code neglect null values.  


SELECT email_id
FROM students
WHERE email_id IS NOT NULL
ORDER BY email_id DESC
LIMIT 1;

-----Constraint to not allow negative values

ALTER TABLE Students
ADD CONSTRAINT CHK_Student_ID_NonNegative CHECK (Student_ID >= 0);

-----constraint to not allow date before 2000

ALTER TABLE Students
ADD CONSTRAINT CHK_Enrollment_Date_After_2000 CHECK (Enrollment_Date >= '2000-01-01');