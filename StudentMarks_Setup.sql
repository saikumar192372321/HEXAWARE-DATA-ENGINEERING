
IF DB_ID('StudentMarksLab') IS NULL
BEGIN
    CREATE DATABASE StudentMarksLab;
END
GO

USE StudentMarksLab;
GO



CREATE TABLE dbo.Courses
(
    CourseId INT PRIMARY KEY,
    CourseName VARCHAR(30) NOT NULL
);
GO



CREATE TABLE dbo.Students
(
    StudentId INT NOT NULL,
    StudentName VARCHAR(30) NOT NULL,
    CourseId INT NOT NULL,
    Marks INT NOT NULL CHECK (Marks BETWEEN 0 AND 100),

    FOREIGN KEY (CourseId)
    REFERENCES dbo.Courses(CourseId)
);
GO



INSERT INTO dbo.Courses
(CourseId, CourseName)
VALUES
(1, 'SQL'),
(2, 'Python'),
(3, 'Java'),
(4, 'Angular');
GO



INSERT INTO dbo.Students
(StudentId, StudentName, CourseId, Marks)
VALUES
(1, 'Asha', 1, 95),
(2, 'Bilal', 1, 90),
(3, 'Diya', 1, 90),
(4, 'Kabir', 1, 80),
(5, 'Meera', 1, 80),
(6, 'Ravi', 1, 75),
(7, 'Sara', 2, 95),
(8, 'Arun', 2, 85),
(9, 'Zoya', 2, 85),
(10, 'John', 2, 65),
(11, 'Isha', 3, 88),
(12, 'Omar', 3, 68);
GO


SELECT * FROM dbo.Courses;


SELECT * FROM dbo.Students;
GO

USE StudentMarksLab;
GO


SELECT *
FROM dbo.Students
ORDER BY Marks DESC;


SELECT StudentName, Marks
FROM dbo.Students
WHERE Marks >= 85
ORDER BY Marks DESC;
GO


SELECT
    S.StudentName,
    C.CourseName,
    S.Marks
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C
ON S.CourseId = C.CourseId;



SELECT
    S.StudentName,
    C.CourseName,
    S.Marks
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C
ON S.CourseId = C.CourseId
WHERE C.CourseName = 'Python';



SELECT
    S.StudentName,
    S.Marks,
    C.CourseName
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C
ON S.CourseId = C.CourseId
WHERE S.Marks >= 90;



SELECT
    C.CourseId,
    C.CourseName,
    S.StudentId,
    S.StudentName,
    S.Marks
FROM dbo.Courses AS C
LEFT JOIN dbo.Students AS S
ON C.CourseId = S.CourseId;



SELECT
    C.CourseId,
    C.CourseName
FROM dbo.Courses AS C
LEFT JOIN dbo.Students AS S
ON C.CourseId = S.CourseId
WHERE S.StudentId IS NULL;


SELECT
    C.CourseName,
    COUNT(S.StudentId) AS TotalStudents
FROM dbo.Courses AS C
LEFT JOIN dbo.Students AS S
ON C.CourseId = S.CourseId
GROUP BY C.CourseId, C.CourseName
ORDER BY C.CourseId;
GO

SELECT
    StudentName,
    Marks
FROM dbo.Students
WHERE Marks =
(
    SELECT MAX(Marks)
    FROM dbo.Students
);



SELECT
    StudentName,
    Marks
FROM dbo.Students
WHERE Marks =
(
    SELECT MIN(Marks)
    FROM dbo.Students
);



SELECT
    StudentName,
    Marks
FROM dbo.Students
WHERE Marks >
(
    SELECT AVG(CAST(Marks AS DECIMAL(10,2)))
    FROM dbo.Students
);



SELECT
    StudentId,
    StudentName,
    Marks
FROM dbo.Students
WHERE CourseId =
(
    SELECT CourseId
    FROM dbo.Courses
    WHERE CourseName = 'Java'
);


SELECT
    MAX(Marks) AS SecondHighestMarks
FROM dbo.Students
WHERE Marks <
(
    SELECT MAX(Marks)
    FROM dbo.Students
);
GO



SELECT
    StudentName,
    Marks,
    ROW_NUMBER() OVER
    (
        ORDER BY Marks DESC, StudentId
    ) AS RowNum
FROM dbo.Students
WHERE CourseId = 1
ORDER BY Marks DESC, StudentId;



SELECT
    StudentName,
    Marks,
    ROW_NUMBER() OVER
    (
        ORDER BY Marks DESC, StudentId
    ) AS RowNum,

    RANK() OVER
    (
        ORDER BY Marks DESC
    ) AS RankNum

FROM dbo.Students
WHERE CourseId = 1
ORDER BY Marks DESC, StudentId;



SELECT
    StudentName,
    Marks,

    ROW_NUMBER() OVER
    (
        ORDER BY Marks DESC, StudentId
    ) AS RowNum,

    RANK() OVER
    (
        ORDER BY Marks DESC
    ) AS RankNum,

    DENSE_RANK() OVER
    (
        ORDER BY Marks DESC
    ) AS DenseRankNum

FROM dbo.Students
WHERE CourseId = 1
ORDER BY Marks DESC, StudentId;



SELECT
    StudentName,
    Marks,

    RANK() OVER
    (
        ORDER BY Marks DESC
    ) AS RankNum,

    DENSE_RANK() OVER
    (
        ORDER BY Marks DESC
    ) AS DenseRankNum

FROM dbo.Students
WHERE CourseId = 1
AND StudentName = 'Kabir';



SELECT
    StudentName,
    Marks,

    RANK() OVER
    (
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



SELECT *
FROM dbo.Students WITH (FORCESEEK)
WHERE StudentId = 4;
GO


SELECT * FROM dbo.Courses;


SELECT * FROM dbo.Students
ORDER BY StudentId;


SELECT COUNT(*) AS TotalStudents
FROM dbo.Students;


SELECT AVG(CAST(Marks AS DECIMAL(10,2))) AS AverageMarks
FROM dbo.Students;


SELECT MAX(Marks) AS HighestMarks
FROM dbo.Students;


SELECT MIN(Marks) AS LowestMarks
FROM dbo.Students;


SELECT
    C.CourseName,
    AVG(CAST(S.Marks AS DECIMAL(10,2))) AS AverageMarks
FROM dbo.Courses C
LEFT JOIN dbo.Students S
ON C.CourseId = S.CourseId
GROUP BY C.CourseId, C.CourseName
ORDER BY C.CourseId;
GO