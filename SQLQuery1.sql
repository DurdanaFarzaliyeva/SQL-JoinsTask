CREATE DATABASE UniversityDB
USE UniversityDB
CREATE TABLE Faculties(
FacultyID INT IDENTITY(1,1) Primary Key,
FacultyName VARCHAR(100) NOT NULL,
DeanName VARCHAR(100) NOT NULL);

CREATE TABLE Students(
StudentID INT IDENTITY(1,1) Primary Key,
FirstName VARCHAR(50) NOT NULL,
LastName VARCHAR(50) NOT NULL,
FacultyID INT,
EnrollmentYear INT,
FOREIGN KEY (FacultyID) REFERENCES Faculties(FacultyID))

CREATE TABLE Courses (
    CourseID INT IDENTITY(1,1) PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    Credits INT,
    FacultyID INT,
    FOREIGN KEY (FacultyID) REFERENCES Faculties(FacultyID)
);

CREATE TABLE Grades (
    GradeID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    Grade DECIMAL(4,2),
    Semester VARCHAR(20),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Faculties (FacultyName, DeanName) 
VALUES
('Tətbiqi Riyaziyyat və Kibernetika', 'Elmir Abdullayev'),
('Mexaniki Riyaziyyat', 'Aysel Məmmədova'),
('Fizika', 'Natiq İsmayılov'),
('Kimya', 'Zəhra Xəlilova');

INSERT INTO Students (FirstName, LastName, FacultyID, EnrollmentYear) 
VALUES
('Dürdanə', 'Fərzəliyeva', 1, 2023),
('Fatimə', 'Abbasova', 2, 2023),
('Vüsal', 'Əmirxanov', 3, 2022),
('Məryəm', 'Quliyeva', 4, 2021),
('Vüqar', 'Şahbazov', NULL, 2020),
('İsmət', 'Hüseynov', 1, 2022);

INSERT INTO Courses (CourseName, Credits, FacultyID) 
VALUES
('Proqramlaşdırmanın əsasları', 6, 1),
('Diskret Riyaziyyat', 5, 2),
('Kvant Mexanikası', 4, 3),
('Ümumi Kimya', 5, 4),
('Alqoritmin analizi', 6, 1);

INSERT INTO Grades (StudentID, CourseID, Grade, Semester) 
VALUES
(1, 1, 85.50, 'Fall 2023'),
(2, 2, 70.00, 'Spring 2023'),
(3, 3, 90.00, 'Fall 2023'),
(4, 4, 78.50, 'Spring 2023'),
(1, 5, 92.00, 'Fall 2023'),
(5, 1, NULL, 'Spring 2023'),
(6, 1, 88.50, 'Fall 2023');


--80-dən yuxarı qiymət alan tələbələrin siyahısını göstərin (ad, soyad, fənn, qiymət). 
--Nəticəni qiymətə görə azalan ardıcıllıqla sıralayın.
SELECT 
s.FirstName, 
s.LastName, 
c.CourseName, 
g.Grade
FROM Grades g
JOIN Students s ON g.StudentID = s.StudentID
JOIN Courses c ON g.CourseID = c.CourseID
WHERE g.Grade > 80
ORDER BY g.Grade DESC;

--2022-ci ildə qeydiyyatdan keçən və FacultyID = 1 olan tələbələri seçin.
SELECT 
    FirstName, 
    LastName, 
    EnrollmentYear
FROM Students
WHERE EnrollmentYear = 2022 AND FacultyID = 1;


--Yalnız qiyməti olan tələbələrin adı, soyadı, fənn adı, qiyməti və fakultə adını göstərin.
SELECT 
    s.FirstName, 
    s.LastName, 
    c.CourseName, 
    g.Grade, 
    f.FacultyName
FROM Grades g
JOIN Students s ON g.StudentID = s.StudentID
JOIN Courses c ON g.CourseID = c.CourseID
JOIN Faculties f ON c.FacultyID = f.FacultyID
WHERE g.Grade IS NOT NULL;

--Qiyməti olmayan tələbələr də görünməlidir (NULL dəyərləri ilə)
SELECT 
    s.FirstName, 
    s.LastName, 
    c.CourseName, 
    g.Grade, 
    f.FacultyName
FROM Students s
LEFT JOIN Grades g ON s.StudentID = g.StudentID
LEFT JOIN Courses c ON g.CourseID = c.CourseID
LEFT JOIN Faculties f ON c.FacultyID = f.FacultyID;

--Bütün fənnləri göstərin. Hər fənni hansı tələbələrin aldığını və qiymətlərini əlavə edin.
SELECT 
    c.CourseName, 
    s.FirstName, 
    s.LastName, 
    g.Grade
FROM Courses c
LEFT JOIN Grades g ON c.CourseID = g.CourseID
LEFT JOIN Students s ON g.StudentID = s.StudentID;

