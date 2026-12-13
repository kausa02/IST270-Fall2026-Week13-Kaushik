-- Week 13 answers
-- Save your INSERT, UPDATE, DELETE, and SELECT statements here.
-- Part 1: Inspect the starting rows
-- Verified: 2 tutors (Grace Hopper, Alan Turing) and 3 students (Ada Lovelace, Katherine Johnson, Marie Curie).
SELECT * FROM Tutors ORDER BY TutorID;
SELECT * FROM Students ORDER BY StudentID;

-- Part 2
-- Added Dorothy Vaughan (dorothy@example.com) using View/Edit Data -> All Rows

-- Part 3
INSERT INTO Tutors (FirstName, LastName, Email)
VALUES ('Annie', 'Easley', 'annie@example.com');

SELECT * FROM Tutors ORDER BY TutorID;
-- The pgAdmin data editor is convenient for quick manual edits or viewing small tables visually, and SQL INSERT statements are faster for adding multiple rows.

-- Part 4
INSERT INTO Students (FirstName, LastName, Major) VALUES
('Mary', 'Jackson', 'Mathematics'),
('Mae', 'Jemison', 'Engineering');

SELECT * FROM Students ORDER BY StudentID;

-- Part 5
-- INSERT INTO Tutors (FirstName, LastName, Email) VALUES ('New', 'Tutor', 'grace@navy.mil');
-- Rejected due to unique constraint on Email: tutors_email_key

-- Part 6
SELECT * FROM Students
WHERE FirstName = 'Katherine' AND LastName = 'Johnson';

UPDATE Students
SET Major = 'Applied Mathematics'
WHERE StudentID = 2;

SELECT * FROM Students
WHERE FirstName = 'Katherine' AND LastName = 'Johnson';

SELECT * FROM Students
WHERE FirstName = 'Marie' AND LastName = 'Curie';

DELETE FROM Students
WHERE StudentID = 3;

SELECT * FROM Students ORDER BY StudentID;

-- Part 7
SELECT * FROM Tutors ORDER BY TutorID;
SELECT * FROM Students ORDER BY StudentID;

INSERT INTO Subjects (SubjectName) VALUES
('Database Design'),
('Python'),
('Calculus');

SELECT * FROM Subjects ORDER BY SubjectID;

INSERT INTO TutorSubjects (TutorID, SubjectID) VALUES
(1, 1),
(1, 2),
(2, 2),
(3, 3),
(4, 3);

SELECT * FROM TutorSubjects ORDER BY TutorID, SubjectID;

INSERT INTO Appointments (AppointmentDateTime, Location, TutorID, StudentID) VALUES
('2026-11-16 14:00-05', 'Library Room 204', 1, 1),
('2026-11-17 10:30-05', 'Science Hall 101', 3, 4),
('2026-11-18 15:00-05', 'Library Room 204', 4, 2);

SELECT * FROM Appointments ORDER BY AppointmentID;

-- Question 1: Which appointments are in a location you chose?
SELECT * FROM Appointments
WHERE Location = 'Library Room 204'
ORDER BY AppointmentDateTime;

-- Question 2: Which SubjectID values are linked to one tutor in TutorSubjects?
SELECT TutorID, FirstName, LastName FROM Tutors
WHERE FirstName = 'Grace' AND LastName = 'Hopper';

SELECT SubjectID FROM TutorSubjects
WHERE TutorID = 1
ORDER BY SubjectID;

-- Question 3: Which students have Mathematics as their major?
SELECT * FROM Students
WHERE Major = 'Mathematics'
ORDER BY StudentID;