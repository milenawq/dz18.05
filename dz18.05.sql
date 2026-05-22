USE mydb
GO

DROP TABLE IF EXISTS [Employees]

CREATE TABLE [Employees]
(
    [Employee_id] INT PRIMARY KEY IDENTITY(1000,1),
    [Employee_name] VARCHAR(50) UNIQUE,
    [Department] VARCHAR(50) DEFAULT 'Невідомо',
    [Salary] DECIMAL(10,2) CHECK([Salary] >= 0),
    [Hire_date] DATE NOT NULL
)

INSERT INTO [Employees] VALUES
('Andrey', 'Developer', 35000, '2024-01-15'),
('Ivan', 'HR', 25000, '2023-06-10'),
('Oleg', 'Manager', 40000, '2022-09-01'),
('Julia', 'Designer', 30000, '2024-03-20')
GO

SELECT * FROM [Employees]