-- Phần thực hiện của Lê Xuân Nhã (Thành viên Nhóm 6)
-- Thiết kế cơ sở dữ liệu chuẩn 3NF và truy vấn thực hành trên SQL Server

CREATE DATABASE QuanLyCuaHangDienThoai_Nhom6;
GO
USE QuanLyCuaHangDienThoai_Nhom6;
GO

CREATE TABLE NHANVIEN (
    MaNV VARCHAR(10) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    TenDangNhap VARCHAR(50) UNIQUE NOT NULL,
    MatKhau VARCHAR(100) NOT NULL,
    VaiTro NVARCHAR(30) NOT NULL
);

CREATE TABLE SANPHAM (
    MaSP VARCHAR(10) PRIMARY KEY,
    TenSP NVARCHAR(150) NOT NULL,
    HangSX NVARCHAR(50) NOT NULL,
    GiaNhap DECIMAL(18,0) NOT NULL,
    GiaBan DECIMAL(18,0) NOT NULL,
    ThoiHanBaoHanhThang INT DEFAULT 12
);

CREATE TABLE THIETBI_IMEI (
    SoIMEI VARCHAR(20) PRIMARY KEY,
    MaSP VARCHAR(10) NOT NULL FOREIGN KEY REFERENCES SANPHAM(MaSP),
    TrangThai NVARCHAR(30) DEFAULT N'Sẵn sàng bán',
    NgayNhap DATE DEFAULT GETDATE()
);

CREATE TABLE KHACHHANG (
    MaKH INT IDENTITY(1,1) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    SoDienThoai VARCHAR(15) NOT NULL
);

CREATE TABLE DONHANG (
    MaDH VARCHAR(20) PRIMARY KEY,
    MaKH INT NOT NULL FOREIGN KEY REFERENCES KHACHHANG(MaKH),
    MaNV VARCHAR(10) NOT NULL FOREIGN KEY REFERENCES NHANVIEN(MaNV),
    NgayLap DATETIME DEFAULT GETDATE(),
    PhuongThucTT NVARCHAR(30) NOT NULL,
    TongTien DECIMAL(18,0) NOT NULL,
    TongGiaVon DECIMAL(18,0) NOT NULL,
    LoiNhuan DECIMAL(18,0) NOT NULL
);

CREATE TABLE CHITIET_DONHANG (
    MaCT INT IDENTITY(1,1) PRIMARY KEY,
    MaDH VARCHAR(20) NOT NULL FOREIGN KEY REFERENCES DONHANG(MaDH),
    SoIMEI VARCHAR(20) UNIQUE NOT NULL FOREIGN KEY REFERENCES THIETBI_IMEI(SoIMEI),
    DonGiaBan DECIMAL(18,0) NOT NULL,
    GiaVonLucBan DECIMAL(18,0) NOT NULL
);

CREATE TABLE PHIEUBAOHANH (
    MaPBH INT IDENTITY(1,1) PRIMARY KEY,
    SoIMEI VARCHAR(20) NOT NULL FOREIGN KEY REFERENCES THIETBI_IMEI(SoIMEI),
    NgayTiepNhan DATE DEFAULT GETDATE(),
    MoTaLoi NVARCHAR(255) NOT NULL,
    TrangThaiXuLy NVARCHAR(50) DEFAULT N'Đang xử lý'
);
GO

INSERT INTO NHANVIEN VALUES
('NV01', N'Chăm H Ban Mai', 'admin', '123456', N'Quản lý'),
('NV02', N'Lê Xuân Nhã', 'banhang', '123456', N'Bán hàng'),
('NV03', N'Trần Huỳnh Minh Đương', 'kho', '123456', N'Kho');

INSERT INTO SANPHAM VALUES
('SP01', N'iPhone 16 Pro Max 256GB', N'Apple', 29500000, 33990000, 12),
('SP02', N'Samsung Galaxy Z Flip6 256GB', N'Samsung', 21000000, 24990000, 12),
('SP03', N'Xiaomi 14 256GB', N'Xiaomi', 15500000, 18490000, 18),
('SP04', N'OPPO Reno12 5G 256GB', N'OPPO', 9800000, 11990000, 12);

INSERT INTO THIETBI_IMEI (SoIMEI, MaSP, TrangThai) VALUES
('356789012345601', 'SP01', N'Sẵn sàng bán'),
('356789012345602', 'SP01', N'Sẵn sàng bán'),
('358901234567801', 'SP02', N'Sẵn sàng bán'),
('864512098765401', 'SP03', N'Sẵn sàng bán'),
('869012345678901', 'SP04', N'Sẵn sàng bán');
GO
-- ==========================================
-- PHẦN TRUY VẤN THỰC HÀNH NGHIỆP VỤ (BÀI 6)
-- ==========================================

-- 1. Xem danh sách điện thoại đang sẵn sàng bán kèm số IMEI
SELECT 
    imei.SoIMEI,
    sp.MaSP,
    sp.TenSP,
    sp.HangSX,
    sp.GiaBan,
    imei.TrangThai,
    imei.NgayNhap
FROM THIETBI_IMEI imei
JOIN SANPHAM sp ON imei.MaSP = sp.MaSP
WHERE imei.TrangThai = N'Sẵn sàng bán';

-- 2. Tra cứu thông tin mua hàng và hạn bảo hành theo số IMEI
SELECT 
    imei.SoIMEI,
    sp.TenSP,
    kh.HoTen AS TenKhachHang,
    kh.SoDienThoai,
    dh.MaDH,
    dh.NgayLap AS NgayMua,
    sp.ThoiHanBaoHanhThang,
    DATEADD(MONTH, sp.ThoiHanBaoHanhThang, dh.NgayLap) AS NgayHetHanBaoHanh
FROM CHITIET_DONHANG ct
JOIN DONHANG dh ON ct.MaDH = dh.MaDH
JOIN KHACHHANG kh ON dh.MaKH = kh.MaKH
JOIN THIETBI_IMEI imei ON ct.SoIMEI = imei.SoIMEI
JOIN SANPHAM sp ON imei.MaSP = sp.MaSP
WHERE imei.SoIMEI = '356789012345601';

-- 3. Thống kê tổng doanh thu, tổng giá vốn và lợi nhuận
SELECT 
    COUNT(MaDH) AS TongSoDonHang,
    ISNULL(SUM(TongTien), 0) AS TongDoanhThu,
    ISNULL(SUM(TongGiaVon), 0) AS TongGiaVon,
    ISNULL(SUM(LoiNhuan), 0) AS TongLoiNhuan
FROM DONHANG;
