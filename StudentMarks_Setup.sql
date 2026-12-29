IF DB_ID('StudentMarksLab') IS NULL
BEGIN
    CREATE DATABASE StudentMarksLab;
END;
GO

USE StudentMarksLab;
GO


IF OBJECT_ID('dbo.Students', 'U') IS NOT NULL
    DROP TABLE dbo.Students;
GO

IF OBJECT_ID('dbo.Courses', 'U') IS NOT NULL
    DROP TABLE dbo.Courses;
GO


CREATE TABLE dbo.Courses
(
    CourseId INT PRIMARY KEY,
    CourseName VARCHAR(50) NOT NULL
);
GO


CREATE TABLE dbo.Students
(
    StudentId INT IDENTITY(1,1),
    StudentName VARCHAR(100) NOT NULL,
    CourseId INT NOT NULL,
    Marks INT NOT NULL,

    CONSTRAINT PK_Students
        PRIMARY KEY NONCLUSTERED (StudentId),

    CONSTRAINT FK_Students_Courses
        FOREIGN KEY (CourseId)
        REFERENCES dbo.Courses(CourseId),

    CONSTRAINT CK_Students_Marks
        CHECK (Marks BETWEEN 0 AND 100)
);
GO


INSERT INTO dbo.Courses (CourseId, CourseName)
VALUES
(1, 'SQL'),
(2, 'Python'),
(3, 'Java'),
(4, 'Angular');
GO


INSERT INTO dbo.Students
(StudentName, CourseId, Marks)
VALUES

('Asha', 1, 95),
('Bilal', 1, 90),
('Diya', 1, 90),
('Kabir', 1, 80),
('Meera', 1, 80),
('Ravi', 1, 75),


('Priya', 2, 95),
('Kiran', 2, 88),
('Nisha', 2, 88),
('Arjun', 2, 72),


('Omar', 3, 90),
('Tara', 3, 65);
GO


SELECT *
FROM dbo.Students
ORDER BY Marks DESC;
GO


SELECT StudentName, Marks
FROM dbo.Students
WHERE Marks >= 85;
GO



SELECT
    S.StudentName,
    C.CourseName
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C
ON S.CourseId = C.CourseId;
GO


SELECT
    S.StudentName,
    C.CourseName,
    S.Marks
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C
ON S.CourseId = C.CourseId;
GO


SELECT
    S.StudentName,
    C.CourseName,
    S.Marks
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C
ON S.CourseId = C.CourseId
WHERE C.CourseName = 'Python';
GO


SELECT
    S.StudentName,
    S.Marks,
    C.CourseName
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C
ON S.CourseId = C.CourseId
WHERE S.Marks >= 90;
GO


SELECT
    C.CourseName,
    S.StudentName,
    S.StudentId
FROM dbo.Courses AS C
LEFT JOIN dbo.Students AS S
ON C.CourseId = S.CourseId;
GO


SELECT
    C.CourseName
FROM dbo.Courses AS C
LEFT JOIN dbo.Students AS S
ON C.CourseId = S.CourseId
WHERE S.StudentId IS NULL;
GO


SELECT
    C.CourseName,
    COUNT(S.StudentId) AS TotalStudents
FROM dbo.Courses AS C
LEFT JOIN dbo.Students AS S
ON C.CourseId = S.CourseId
GROUP BY C.CourseName
ORDER BY C.CourseId;
GO



SELECT
    StudentName,
    Marks
FROM dbo.Students
WHERE Marks = (
    SELECT MAX(Marks)
    FROM dbo.Students
);
GO


SELECT
    StudentName,
    Marks
FROM dbo.Students
WHERE Marks = (
    SELECT MIN(Marks)
    FROM dbo.Students
);
GO


SELECT
    StudentName,
    Marks
FROM dbo.Students
WHERE Marks > (
    SELECT AVG(Marks)
    FROM dbo.Students
);
GO


SELECT
    StudentName,
    Marks
FROM dbo.Students
WHERE CourseId = (
    SELECT CourseId
    FROM dbo.Courses
    WHERE CourseName = 'Java'
);
GO


SELECT
    MAX(Marks) AS SecondHighestMarks
FROM dbo.Students
WHERE Marks < (
    SELECT MAX(Marks)
    FROM dbo.Students
);
GO



SELECT
    StudentName,
    Marks,

    ROW_NUMBER() OVER (
        ORDER BY Marks DESC, StudentId
    ) AS RowNum,

    RANK() OVER (
        ORDER BY Marks DESC
    ) AS RankNum,

    DENSE_RANK() OVER (
        ORDER BY Marks DESC
    ) AS DenseRankNum

FROM dbo.Students
WHERE CourseId = 1
ORDER BY Marks DESC, StudentId;
GO


SELECT
    StudentName,
    Marks,

    RANK() OVER (
        ORDER BY Marks DESC
    ) AS RankNum

FROM dbo.Students
WHERE CourseId = 2
ORDER BY Marks DESC;
GO



CREATE UNIQUE CLUSTERED INDEX IX_StudentId
ON dbo.Students(StudentId);
GO


SELECT *
FROM dbo.Students WITH (FORCESCAN)
WHERE StudentId = 4;
GO


SELECT *
FROM dbo.Students WITH (FORCESEEK)
WHERE StudentId = 4;
GO



SELECT * FROM dbo.Courses;

SELECT * FROM dbo.Students;


