create database ss07;
use ss07;
create table SanPham(
 MaSanPham int primary key,
    TenSanPham varchar(255),
    DanhMuc varchar(100),
    GiaBan int,
    SoLuongTon int
);
INSERT INTO SanPham(MaSanPham,TenSanPham,DanhMuc,GiaBan,SoLuongTon)
values (1, 'Laptop Dell XPS 13', 'Laptop', 28000000, 15),
(2, 'iPhone 14 Pro Max', 'Điện thoại', 32000000, 30),
(3, 'Bàn phím cơ Logitech', 'Phụ kiện', 2500000, 50),
(4, 'Laptop MacBook Air M2', 'Laptop', 29500000, 20),
(5, 'Samsung Galaxy S23 Ultra', 'Điện thoại', 26000000, 25),
(6, 'Chuột không dây Fuhlen', 'Phụ kiện', 450000, 100);
-- Tìm các sản phẩm có giá bán nằm trong khoảng từ 20,000,000 đến 30,000,000. (Sử dụng BETWEEN)
select *
from SanPham
where GiaBan between 20000000 and 30000000;
-- Tìm tất cả các sản phẩm có tên chứa từ "Laptop". (Sử dụng LIKE)
select *
from SanPham
where TenSanPham like 'Laptop%';
-- Đếm tổng số sản phẩm thuộc danh mục 'Phụ kiện'. Đặt tên cột kết quả là so_luong_phu_kien. (Sử dụng COUNT và AS)
-- Tính số lượng sản phẩm trong bảng product
SELECT COUNT(*) AS so_luong_phu_kien
FROM SanPham
WHERE DanhMuc = 'Phụ kiện';
-- Liệt kê 3 sản phẩm có giá bán cao nhất. (Sử dụng ORDER BY và LIMIT)
select *
from SanPham
order by GiaBan limit 3;


create table Sach(
 MaSach int primary key,
    TieuDe varchar(255),
    TacGia varchar(255),
    TheLoai varchar(100),
    NamXuatBan int,
    TrangThai varchar(50)
);
INSERT INTO Sach(MaSach,TieuDe,TacGia,TheLoai,NamXuatBan,TrangThai)
values(1, 'Dế Mèn phiêu lưu ký', 'Tô Hoài', 'Văn học', 1941, 'Có sẵn'),
(2, 'Cho tôi xin một vé đi tuổi thơ', 'Nguyễn Nhật Ánh', 'Văn học', 2008, 'Đã mượn'),
(3, 'Số đỏ', 'Vũ Trọng Phụng', 'Tiểu thuyết', 1936, 'Có sẵn'),
(4, 'Nhà giả kim', 'Paulo Coelho', 'Tiểu thuyết', 1988, 'Có sẵn'),
(5, 'Mắt biếc', 'Nguyễn Nhật Ánh', 'Văn học', 1990, 'Đã mượn'),
(6, 'Trên đường băng', 'Tony Buổi Sáng', 'Kỹ năng sống', 2015, 'Có sẵn'),
(7, 'Đắc nhân tâm', 'Dale Carnegie', 'Kỹ năng sống', 1936, 'Có sẵn');
-- Tìm tất cả các cuốn sách của tác giả 'Nguyễn Nhật Ánh'.
SELECT *
FROM Sach
WHERE TacGia = 'Nguyễn Nhật Ánh';
-- Liệt kê tất cả các cuốn sách thuộc thể loại 'Văn học' hoặc 'Tiểu thuyết'. (Sử dụng IN)
SELECT *
FROM sach
WHERE TheLoai IN ('Văn học', 'Tiểu thuyết');
-- Đếm số lượng sách hiện đang ở trạng thái 'Đã mượn'.
select *
from Sach
where TrangThai = 'Đã mượn';
-- Liệt kê 2 cuốn sách cũ nhất trong thư viện (dựa vào năm xuất bản).
SELECT *
FROM sach
ORDER BY NamXuatBan ASC
LIMIT 2;
create table Phim(
  PhimId int primary key,
        TieuDe varchar(255),
        DaoDien varchar(255),
        NamPhatHanh int,
        TheLoai varchar(100),
        DiemDanhGia DECIMAL(3,1)
);
INSERT INTO Phim(PhimID,TieuDe,DaoDien,NamPhatHanh,TheLoai,DiemDanhGia)
values (1, 'Inception', 'Christopher Nolan', 2010, 'Khoa học viễn tưởng', 8.8),
(2, 'The Dark Knight', 'Christopher Nolan', 2008, 'Hành động', 9.0),
(3, 'Parasite', 'Bong Joon Ho', 2019, 'Tâm lý', 8.5),
(4, 'Mắt Biếc', 'Victor Vũ', 2019, 'Lãng mạn', 7.8),
(5, 'Interstellar', 'Christopher Nolan', 2014, 'Khoa học viễn tưởng', 8.6),
(6, 'Avengers: Endgame', 'Anthony Russo', 2019, 'Hành động', 8.4),
(7, 'Joker', 'Todd Phillips', 2019, 'Tâm lý', 8.4);
-- Tìm tất cả các bộ phim của đạo diễn 'Christopher Nolan'.
select *
from Phim
where DaoDien ='Christopher Nolan' ;
-- Liệt kê các bộ phim được phát hành trong thập kỷ 2010 (từ năm 2010 đến 2019). (Sử dụng BETWEEN)
select *
from Phim
where NamPhatHanh between 2010 and 2019 ;
-- Tính điểm đánh giá trung bình của tất cả các bộ phim trong danh sách. Đặt tên cột là diem_trung_binh. (Sử dụng AVG và AS)
SELECT AVG(DiemDanhGia) AS DiemTrungBinh
FROM phim;
-- Liệt kê 3 bộ phim có điểm đánh giá cao nhất, sắp xếp theo thứ tự điểm từ cao đến thấp.
select *
from Phim
Order by DiemDanhGia DESC limit  3;



USE qtkd2;
-- Tạo bảng mon_an
CREATE TABLE MonAn (
    MonAnId INT PRIMARY KEY,
    TenMon VARCHAR(255),
    DanhMuc VARCHAR(100),
    GiaTien INT,
    TrangThaiPhucVu VARCHAR(50)
);
-- Chèn dữ liệu mẫu
INSERT INTO MonAn (MonAnId, TenMon, DanhMuc, GiaTien, TrangThaiPhucVu) 
VALUES (1, 'Phở Bò Tái', 'Món chính', 50000, 'Đang phục vụ'),
(2, 'Cơm Gà Xối Mỡ', 'Món chính', 45000, 'Đang phục vụ'),
(3, 'Gỏi Cuốn Tôm Thịt', 'Khai vị', 30000, 'Đang phục vụ'),
(4, 'Bún Bò Huế', 'Món chính', 55000, 'Tạm ngưng'),
(5, 'Nước Cam Ép', 'Đồ uống', 25000, 'Đang phục vụ'),
(6, 'Chè Hạt Sen', 'Tráng miệng', 20000, 'Đang phục vụ'),
(7, 'Cà Phê Sữa Đá', 'Đồ uống', 22000, 'Đang phục vụ'),
(8, 'Bò Lúc Lắc', 'Món chính', 70000, 'Đang phục vụ');
-- Liệt kê các món ăn thuộc danh mục 'Món chính' hoặc 'Khai vị'. (Sử dụng IN)
SELECT *
FROM MonAn
WHERE DanhMuc IN ('Món chính', 'Khai vị');
-- Tìm món ăn có giá rẻ nhất trong số các món đang được phục vụ ('Đang phục vụ'). (Kết hợp MIN và WHERE)
SELECT *
FROM MonAn
WHERE GiaTien = (
    SELECT MIN(GiaTien)
    FROM MonAn
    WHERE TrangThaiPhucVu = 'Đang phục vụ'
)
AND TrangThaiPhucVu = 'Đang phục vụ';
-- Tìm tất cả các món ăn có chữ 'Bò' trong tên món. (Sử dụng LIKE)
select *
from MonAn
where TenMon LIKE '%Bò%';
-- Liệt kê 3 món ăn có giá tiền từ thấp đến cao nhất. (Sử dụng ORDER BY và LIMIT)
SELECT *
FROM MonAn
ORDER BY GiaTien ASC
LIMIT 3;