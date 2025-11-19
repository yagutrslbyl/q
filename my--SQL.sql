--CREATE DATABASE UniversityDB
--USE UniversityDB
--CREATE TABLE Facultyes(
--FacultyID INT PRIMARY KEY IDENTITY(1,1),
--FacultyName NVARCHAR(100) NOT NULL,
--DeanName VARCHAR(100)
--);


--CREATE TABLE  Students(
--StudentID INT PRIMARY KEY IDENTITY(1,1),
--FirstName  VARCHAR(50) NOT NULL,
--LastName  VARCHAR(50) NOT NULL,
--FacultyID INT,
--FOREIGN KEY(FacultyID) REFERENCES Facultyes(FacultyID),
--EnrollmentYear INT,
--);

--DROP TABLE Faculties

--CREATE TABLE  Courses(
--CourseID INT PRIMARY KEY IDENTITY(1,1),
--CourseName VARCHAR(100) NOT NULL,
--Credits INT,
--FacultyID INT,
--FOREIGN KEY(FacultyID) REFERENCES Facultyes(FacultyID)

--);

--CREATE TABLE Grades(
--GradeID INT PRIMARY KEY IDENTITY(1,1),
--StudentID INT,
--CourseID INT,
--FOREIGN KEY(StudentID) REFERENCES Students(StudentID),
--FOREIGN KEY(CourseID) REFERENCES Courses(CourseID),
--Grade DECIMAL(4,2),
--Semester VARCHAR(20)
--);

--INSERT INTO Facultyes(FacultyName)
--VALUES ('Biologiya'),
--('Kimya'),
--('Kompüter Elmleri'),
--('Riyaziyyat'),
--('Edebiyyat');

--INSERT INTO Students(FirstName, LastName, EnrollmentYear, FacultyID)
--VALUES ('Yagut', 'Rasulbayli', 2023, 3),
--('Habil', 'Narimanov', 2023, 3),
--('Aise', 'Alxasova', 2022, 1),
--('Emin', 'Qanbarly', 2020, 2),
--('Vefa', 'Memmedov', 2021, 4),
--('Hikmet', 'Qarayev', 2019, Null);

--select * from Students

--Insert into Courses(CourseName,FacultyID)
--VALUES ('Data science', 3),
--('Anatomy',1),
--('Gens',2 ),
--('Math', 4),
--('Stories',5);

--INSERT INTO Grades(Grade, StudentID, CourseID, Semester)
--Values (99,1,1,'1'),
--(90,2,1,'2'),
--(80,3,2,'1'),
--(50,4,3,'1'),
--(89,3,4,'2'),
--(30,6,5,'3'),
--(46,2,2,'1');

SELECT s.FirstName, s.LastName, c.CourseName, g.Grade 
FROM Grades g
JOIN Students s ON g.StudentID = s.StudentID
JOIN Courses c ON g.CourseID = c.CourseID
WHERE g.Grade > 80
ORDER BY g.Grade DESC;



