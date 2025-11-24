CREATE DATABASE ProjectManagement;

USE ProjectManagement;

CREATE TABLE Employees(
	EmployeeId VARCHAR(10) PRIMARY KEY,
	FullName VARCHAR(100) NOT NULL,
	HireDate DATE,
	Salary DECIMAL(10, 2) DEFAULT(5000),
	Department ENUM('IT', 'KeToan', 'NhanSu')
);

CREATE TABLE Project(
	ProjectId VARCHAR(10) PRIMARY KEY,
	ProjectName VARCHAR(100) NOT NULL,
	Budget DECIMAL(15, 2)
);

CREATE TABLE Assignment(
	EmployeeId VARCHAR(10), 
    FOREIGN KEY (EmployeeId) REFERENCES Employees(EmployeeId),
	ProjectId VARCHAR(10), 
    FOREIGN KEY (ProjectId) REFERENCES Project(ProjectId),
	WorkedHours INT NOT NULL,
	PRIMARY KEY (EmployeeId, ProjectId)
);

INSERT INTO Employees
VALUES
	('NV01', 'Nguyen Tuan Anh', '2022-01-10', 1500.00, 'IT'),
	('NV02', 'Tran Thi Mai', '2021-05-20', 1200.00, 'KeToan'),
	('NV03', 'Le Van Hung', '2023-03-15', 1400.00, 'IT'),
	('NV04', 'Pham Minh Tuan', '2020-11-02', 1600.00, 'NhanSu'),
	('NV05', 'Hoang Thi Lan', '2022-08-01', 1300.00, 'IT');
    
INSERT INTO Project
VALUES
	('DA01', 'Website Ban Hang', 50000.00),
	('DA02', 'Phan Mem Noi Bo', 30000.00),
	('DA03', 'Tuyen Dung Tai Nang', 10000.00);
    
INSERT INTO Assignment
VALUES
	('NV01', 'DA01', 100),
	('NV01', 'DA02', 50),
	('NV02', 'DA02', 80),
	('NV03', 'DA01', 120),
	('NV03', 'DA03', 30),
	('NV04', 'DA03', 60),
	('NV05', 'DA01', 90);

-- Tăng ngân sách (Budget) của dự án có mã 'DA01' thêm 5000.
UPDATE Project 
SET Budget= Budget + 5000
WHERE ProjectId = 'DA01';

-- Cập nhật số giờ làm (WorkedHours) của nhân viên 'NV01' tại dự án 'DA02' thành 60.
UPDATE Assignment
SET WorkedHours = 60
WHERE EmployeeId = 'NV01' AND ProjectId = 'DA02';

-- Xóa bản ghi phân công của nhân viên 'NV03' khỏi dự án 'DA03'.
DELETE FROM Assignment
WHERE EmployeeId = 'NV03' AND ProjectId = 'DA03';

-- Lấy danh sách nhân viên gồm (EmployeeId, FullName, Salary) thuộc phòng ban 'IT'.
SELECT EmployeeId, FullName, Salary 
FROM Employees
WHERE Department = 'IT';

-- Lấy danh sách các dự án gồm (ProjectId, ProjectName) có ngân sách lớn hơn hoặc bằng 40000.
SELECT ProjectId, ProjectName
FROM Project
WHERE Budget >= 40000;

-- Lấy danh sách phân công (EmployeeId, WorkedHours) của dự án có mã là 'DA01'.
SELECT EmployeeId, WorkedHours
FROM Assignment 
WHERE ProjectId = 'DA01';

-- Tìm kiếm các nhân viên có tên chứa chữ "Tuan".
SELECT EmployeeId, FullName 
FROM Employees
WHERE FullName LIKE '%Tuan%';

-- Lấy danh sách lương của nhân viên (EmployeeId, FullName, Department, Salary), sắp xếp theo thứ tự giảm dần.
SELECT EmployeeId, FullName, Department, Salary
FROM Employees
ORDER BY Salary DESC;

-- Lấy ra thông tin của 3 nhân viên đầu tiên trong bảng nhân viên có lương thấp nhất.
SELECT EmployeeId, FullName, Department, Salary
FROM Employees
ORDER BY Salary ASC
LIMIT 3;

-- Tính tổng số lương mà công ty phải trả cho mỗi phòng ban. Hiển thị: Department, TotalSalary.
SELECT Department, SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY Department;

-- Tính số giờ làm trung bình của các nhân viên trong từng dự án. Hiển thị: ProjectId, AverageWorkedHours.
SELECT ProjectId, AVG(WorkedHours) AS AverageWorkedHours
FROM Assignment 
GROUP BY ProjectId;

-- Tìm những dự án (ProjectId,ProjectName) có ít nhất 2 nhân viên tham gia
SELECT p.ProjectId, p.ProjectName, a.ProjectId, COUNT(a.EmployeeId) AS AttendNumber
FROM Project p
JOIN Assignment a ON a.ProjectId = p.ProjectId
GROUP BY p.ProjectId
HAVING AttendNumber >= 2;