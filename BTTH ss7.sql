-- BTTH
CREATE TABLE Nhan_Vien(
 ID INT PRIMARY KEY,
 Ho_ten VARCHAR(100),
 Phong_ban VARCHAR(50),
 Luong INT,
 Nam_sinh INT
);

INSERT INTO Nhan_vien (ID, Ho_ten, Phong_ban, Luong, Nam_sinh)
VALUES (1, 'Nguyễn Văn An', 'Kỹ thuật', 25000000, 1990),
(2, 'Trần Thị Bình', 'Kinh doanh', 18000000, 1992),
(3, 'Lê Văn Cường', 'Kỹ thuật', 30000000, 1988),
(4, 'Phạm Thị Dung', 'Nhân sự', 16000000, 1995),
(5, 'Hoàng Văn Giang', 'Kỹ thuật', 22000000, 1991),
(6, 'Vũ Thị Hà', 'Kinh doanh', 19000000, 1996),
(7, 'Nguyễn Minh Hùng', 'Kỹ thuật', 35000000, 1989),
(8, 'Đặng Thu Lan', 'Marketing', 21000000, 1994),
(9, 'Bùi Văn Kiên', 'Nhân sự', 17000000, 1997),
(10, 'Ngô Bảo Ngọc', 'Kinh doanh', 20000000, 1993);

-- phan 1
SELECT *
FROM Nhan_vien
WHERE Ho_ten LIKE 'Nguyễn%';

SELECT *
FROM Nhan_vien
WHERE Luong BETWEEN 15000000 AND 20000000;

SELECT *
FROM Nhan_vien
WHERE Phong_ban IN ('Kinh doanh', 'Nhân sự');

-- phan 2
SELECT COUNT(*) AS 'Tổng nhân viên'
FROM Nhan_vien;

SELECT
MAX(Luong) AS 'Lương cao nhất',
MIN(Luong) AS 'Lương thấp nhất'
FROM Nhan_vien;

SELECT AVG(Luong) AS 'Lương trung bình'
FROM Nhan_vien;

-- phan 3
SELECT Phong_ban, COUNT(*) AS 'Số lượng'
FROM Nhan_vien
GROUP BY Phong_ban;

SELECT Phong_ban, AVG(luong) AS 'Lương trung bình'
FROM Nhan_vien
GROUP BY Phong_ban;

SELECT Phong_ban, COUNT(*) AS 'Số lượng'
FROM Nhan_vien
GROUP BY Phong_ban
HAVING COUNT(*) > 3;

SELECT *
FROM Nhan_vien
ORDER BY Luong DESC
LIMIT 3;
