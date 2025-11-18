CREATE DATABASE session07;
USE session07;

-- Bai 1
CREATE TABLE San_pham(
 ID INT PRIMARY KEY,
 Ten_san_pham VARCHAR(255),
 Danh_muc VARCHAR(100),
 Gia_ban INT,
 So_luong_ton INT
);

INSERT INTO San_pham (ID, Ten_san_pham, Danh_muc, Gia_ban, So_luong_ton)
VALUES(1, 'Laptop Dell XPS 13', 'Laptop', 28000000, 15),
(2, 'iPhone 14 Pro Max', 'Điện thoại', 32000000, 30),
(3, 'Bàn phím cơ Logitech', 'Phụ kiện', 2500000, 50),
(4, 'Laptop MacBook Air M2', 'Laptop', 29500000, 20),
(5, 'Samsung Galaxy S23 Ultra', 'Điện thoại', 26000000, 25),
(6, 'Chuột không dây Fuhlen', 'Phụ kiện', 450000, 100),
(7, 'Tai nghe Sony WH-1000XM5', 'Phụ kiện', 8500000, 40),
(8, 'Laptop HP Envy 15', 'Laptop', 24000000, 18);

SELECT *
FROM San_pham
WHERE Gia_ban BETWEEN 20000000 AND 30000000;

SELECT *
FROM San_pham
WHERE Ten_san_pham LIKE '%laptop%';

SELECT COUNT(*) AS So_luong_phu_kien
FROM San_pham
WHERE Danh_muc = 'Phu kien';

SELECT *
FROM San_pham
ORDER BY Gia_ban DESC
LIMIT 3;

-- bai 2
CREATE TABLE Sach(
 ID INT PRIMARY KEY,
 Tieu_de VARCHAR(255),
 Tac_gia VARCHAR(255),
 The_loai VARCHAR(100),
 Nam_xuat_ban INT,
 Trang_thai VARCHAR(50)
);

INSERT INTO Sach (ID, Tieu_de, Tac_gia, The_loai, Nam_xuat_ban, Trang_thai)
VALUES(1, 'Dế Mèn phiêu lưu ký', 'Tô Hoài', 'Văn học', 1941, 'Có sẵn'),
(2, 'Cho tôi xin một vé đi tuổi thơ', 'Nguyễn Nhật Ánh', 'Văn học', 2008, 'Đã mượn'),
(3, 'Số đỏ', 'Vũ Trọng Phụng', 'Tiểu thuyết', 1936, 'Có sẵn'),
(4, 'Nhà giả kim', 'Paulo Coelho', 'Tiểu thuyết', 1988, 'Có sẵn'),
(5, 'Mắt biếc', 'Nguyễn Nhật Ánh', 'Văn học', 1990, 'Đã mượn'),
(6, 'Trên đường băng', 'Tony Buổi Sáng', 'Kỹ năng sống', 2015, 'Có sẵn'),
(7, 'Đắc nhân tâm', 'Dale Carnegie', 'Kỹ năng sống', 1936, 'Có sẵn');
 
SELECT *
FROM Sach
WHERE Tac_gia LIKE 'Nguyễn Nhật Ánh';

SELECT *
FROM Sach
WHERE The_loai IN ('Văn học','Tiểu thuyết');

SELECT COUNT(*) AS So_luong_sach
FROM Sach
WHERE Trang_thai LIKE 'Đã mượn';

SELECT *
FROM Sach
ORDER BY Nam_xuat_ban DESC
LIMIT 2;

-- bai 3
CREATE TABLE Phim(
 ID INT PRIMARY KEY,
 Tieu_de VARCHAR(255),
 Dao_dien VARCHAR(255),
 Nam_phat_hanh INT,
 The_loai VARCHAR(100),
 Diem_danh_gia DECIMAL(3,1)
);

INSERT INTO Phim (ID, Tieu_de, Dao_dien, Nam_phat_hanh, The_loai, Diem_danh_gia)
VALUES (1, 'Inception', 'Christopher Nolan', 2010, 'Khoa học viễn tưởng', 8.8),
(2, 'The Dark Knight', 'Christopher Nolan', 2008, 'Hành động', 9.0),
(3, 'Parasite', 'Bong Joon Ho', 2019, 'Tâm lý', 8.5),
(4, 'Mắt Biếc', 'Victor Vũ', 2019, 'Lãng mạn', 7.8),
(5, 'Interstellar', 'Christopher Nolan', 2014, 'Khoa học viễn tưởng', 8.6),
(6, 'Avengers: Endgame', 'Anthony Russo', 2019, 'Hành động', 8.4),
(7, 'Joker', 'Todd Phillips', 2019, 'Tâm lý', 8.4);

SELECT *
FROM Phim
WHERE Dao_dien LIKE 'Christopher Nolan';

SELECT *
FROM Phim
WHERE Nam_phat_hanh BETWEEN 2010 AND 2019;

SELECT AVG(Diem_danh_gia) AS Diem_danh_gia_trung_binh
FROM Phim
GROUP BY Diem_danh_gia;

SELECT *
FROM Phim
ORDER BY Diem_danh_gia DESC
LIMIT 3;

-- bai 4
CREATE TABLE Mon_an(
 ID INT PRIMARY KEY,
 Ten_mon VARCHAR(255),
 Danh_muc VARCHAR(100),
 Gia_tien INT,
 Trang_thai_phuc_vu VARCHAR(50)
);

INSERT INTO Mon_an (ID, Ten_mon, Danh_muc, Gia_tien, Trang_thai_phuc_vu)
VALUES (1, 'Phở Bò Tái', 'Món chính', 50000, 'Đang phục vụ'),
(2, 'Cơm Gà Xối Mỡ', 'Món chính', 45000, 'Đang phục vụ'),
(3, 'Gỏi Cuốn Tôm Thịt', 'Khai vị', 30000, 'Đang phục vụ'),
(4, 'Bún Bò Huế', 'Món chính', 55000, 'Tạm ngưng'),
(5, 'Nước Cam Ép', 'Đồ uống', 25000, 'Đang phục vụ'),
(6, 'Chè Hạt Sen', 'Tráng miệng', 20000, 'Đang phục vụ'),
(7, 'Cà Phê Sữa Đá', 'Đồ uống', 22000, 'Đang phục vụ'),
(8, 'Bò Lúc Lắc', 'Món chính', 70000, 'Đang phục vụ');

SELECT *
FROM Mon_an
WHERE Danh_muc IN ('Món chính','Khai vị');

SELECT *
FROM mon_an
WHERE gia_tien = (
    SELECT MIN(gia_tien)
    FROM mon_an
    WHERE trang_thai_phuc_vu = 'Đang phục vụ'
);

SELECT *
FROM mon_an
WHERE ten_mon LIKE '%Bò%';

SELECT *
FROM mon_an
ORDER BY gia_tien ASC
LIMIT 3;