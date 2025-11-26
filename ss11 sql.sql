-- session 1
SELECT
    CTDH.id_don_hang,
    S.ten_sach,
    CTDH.so_luong,
    S.gia_ban,
    (CTDH.so_luong * S.gia_ban) AS doanh_thu_dong
FROM
    ChiTietDonHang AS CTDH
INNER JOIN
    Sach AS S ON CTDH.id_sach = S.id_sach
ORDER BY
    doanh_thu_dong DESC;
    
-- session 2
-- Tạo báo cáo hoạt động tổng thể: Viết truy vấn LEFT JOIN để hiển thị ho_ten, email của TẤT CẢ khách hàng cùng với id_giao_dich và so_tien của họ.
SELECT
    KH.ho_ten,
    KH.email,
    GD.id_giao_dich,
    GD.so_tien
FROM
    KhachHang AS KH
LEFT JOIN
    GiaoDich AS GD ON KH.id_khach_hang = GD.id_khach_hang;
-- Trích xuất danh sách khách hàng tích cực: Từ truy vấn trên, hãy lọc để lấy danh sách những khách hàng đã có giao dịch (id_giao_dich IS NOT NULL). Sắp xếp danh sách này theo so_tien giảm dần để tìm ra những người chi tiêu nhiều nhất.
SELECT
    KH.ho_ten,
    KH.email,
    GD.so_tien
FROM
    KhachHang AS KH
LEFT JOIN
    GiaoDich AS GD ON KH.id_khach_hang = GD.id_khach_hang
WHERE
    GD.id_giao_dich IS NOT NULL
ORDER BY
    GD.so_tien DESC; -- Sắp xếp để xác định các giao dịch chi tiêu lớn nhất
-- Trích xuất danh sách khách hàng chưa hoạt động: Cũng từ truy vấn gốc, hãy lọc để lấy danh sách những khách hàng chưa từng có giao dịch (id_giao_dich IS NULL). Đây là danh sách cho chiến dịch "Chúng tôi nhớ bạn".
SELECT DISTINCT
    KH.ho_ten,
    KH.email
FROM
    KhachHang AS KH
LEFT JOIN
    GiaoDich AS GD ON KH.id_khach_hang = GD.id_khach_hang
WHERE
    GD.id_giao_dich IS NULL;
    
-- session 3
CREATE TABLE NhanVien (

    id_nhan_vien INT PRIMARY KEY,

    ho_ten NVARCHAR(100),

    chuc_vu NVARCHAR(100),

    id_quan_ly INT
);
INSERT INTO NhanVien (id_nhan_vien, ho_ten, chuc_vu, id_quan_ly) VALUES

(1, N'Nguyễn Thị Mai', N'Giám đốc dự án', NULL),

(2, N'Trần Văn Hùng', N'Trưởng nhóm Kỹ thuật', 1),

(3, N'Lê Bảo Anh', N'Lập trình viên Senior', 2),

(4, N'Phạm Minh Tuấn', N'Lập trình viên Junior', 2),

(5, N'Vũ Thu Trang', N'Trưởng nhóm Kiểm thử', 1);

-- Tạo sơ đồ báo cáo cơ bản: Viết truy vấn SELF JOIN để hiển thị 3 cột: TenNhanVien, ChucVuNhanVien, TenQuanLy.
SELECT
    NV.ho_ten AS TenNhanVien,
    NV.chuc_vu AS ChucVuNhanVien,
    QL.ho_ten AS TenQuanLy
FROM
    NhanVien AS NV
LEFT JOIN
    NhanVien AS QL ON NV.id_quan_ly = QL.id_nhan_vien;
-- Xem chi tiết một nhóm: Sửa đổi truy vấn trên để chỉ hiển thị những nhân viên báo cáo cho người quản lý có tên là 'Trần Văn Hùng'.
SELECT
    NV.ho_ten AS TenNhanVien,
    NV.chuc_vu AS ChucVuNhanVien,
    QL.ho_ten AS TenQuanLy
FROM
    NhanVien AS NV
INNER JOIN -- Chuyển sang INNER JOIN vì ta chỉ quan tâm đến những người có quản lý
    NhanVien AS QL ON NV.id_quan_ly = QL.id_nhan_vien
WHERE
    QL.ho_ten = N'Trần Văn Hùng';
-- Tạo báo cáo phân cấp chi tiết: Viết một truy vấn mới để hiển thị 4 cột: TenNhanVien, ChucVuNhanVien, TenQuanLy, và ChucVuQuanLy. Báo cáo này cung cấp cái nhìn đầy đủ nhất về mối quan hệ công việc.
SELECT
    NV.ho_ten AS TenNhanVien,
    NV.chuc_vu AS ChucVuNhanVien,
    QL.ho_ten AS TenQuanLy,
    QL.chuc_vu AS ChucVuQuanLy
FROM
    NhanVien AS NV
LEFT JOIN
    NhanVien AS QL ON NV.id_quan_ly = QL.id_nhan_vien;
    
-- sesson 4

CREATE TABLE SanPham (

    id_san_pham VARCHAR(10) PRIMARY KEY,

    ten_san_pham NVARCHAR(255),

    danh_muc NVARCHAR(100)

);

CREATE TABLE KhoHang (

    id_kho INT PRIMARY KEY,

    id_san_pham VARCHAR(10),

    so_luong_ton INT

);

INSERT INTO SanPham (id_san_pham, ten_san_pham, danh_muc) VALUES
('SP001', N'Điện thoại iPhone 15', N'Điện tử'),
('SP002', N'Laptop Dell XPS', N'Điện tử'),
('SP003', N'Nồi chiên không dầu Philips', N'Gia dụng');

INSERT INTO KhoHang (id_kho, id_san_pham, so_luong_ton) VALUES
(1, 'SP001', 50),
(2, 'SP003', 120),
(3, 'SP004', 30),
(4, 'SP005', 15);


-- Tạo báo cáo kiểm toán tổng thể: Viết truy vấn RIGHT JOIN để lấy TẤT CẢ các bản ghi từ KhoHang và thông tin tương ứng từ SanPham. Hiển thị id_kho, id_san_pham (từ bảng KhoHang), so_luong_ton, và ten_san_pham.
SELECT
    KH.id_kho,
    KH.id_san_pham,
    KH.so_luong_ton,
    SP.ten_san_pham,
    SP.danh_muc
FROM
    SanPham AS SP
RIGHT JOIN
    KhoHang AS KH ON SP.id_san_pham = KH.id_san_pham;
-- Lập danh sách tồn kho hợp lệ: Từ báo cáo trên, lọc ra những dòng có thông tin sản phẩm hợp lệ (ten_san_pham IS NOT NULL). Đây là danh sách hàng hóa sẵn sàng để bán.
SELECT
    KH.id_kho,
    KH.id_san_pham,
    KH.so_luong_ton,
    SP.ten_san_pham
FROM
    SanPham AS SP
RIGHT JOIN
    KhoHang AS KH ON SP.id_san_pham = KH.id_san_pham
WHERE
    SP.ten_san_pham IS NOT NULL;
-- Lập danh sách tồn kho cần xử lý: Cũng từ báo cáo tổng thể, lọc ra những dòng không có thông tin sản phẩm (ten_san_pham IS NULL). Đây là danh sách "dữ liệu rác" cần gửi cho bộ phận liên quan để điều tra.
SELECT
    KH.id_kho,
    KH.id_san_pham,
    KH.so_luong_ton
FROM
    SanPham AS SP
RIGHT JOIN
    KhoHang AS KH ON SP.id_san_pham = KH.id_san_pham
WHERE
    SP.ten_san_pham IS NULL;
    
-- sesson 5
CREATE TABLE NhaCungCap (
    id_ncc INT PRIMARY KEY,
    ten_ncc NVARCHAR(100)
);

CREATE TABLE SanPham (
    id_sp INT PRIMARY KEY,
    ten_sp NVARCHAR(100),
    id_ncc INT
);

CREATE TABLE ChiTietDonHang (
    id_don_hang INT,
    id_sp INT,
    so_luong INT,
    PRIMARY KEY (id_don_hang, id_sp)
);

INSERT INTO NhaCungCap (id_ncc, ten_ncc) VALUES (1, N'Vinamilk'), (2, N'Orion'), (3, N'Acecook');

INSERT INTO SanPham (id_sp, ten_sp, id_ncc) VALUES (101, N'Sữa tươi tiệt trùng', 1), (102, N'Sữa chua Probi', 1), (201, N'Bánh Chocopie', 2), (301, N'Mì Hảo Hảo', 3);

INSERT INTO ChiTietDonHang (id_don_hang, id_sp, so_luong) VALUES (1001, 101, 5), (1001, 301, 10), (1002, 201, 3), (1003, 102, 12), (1003, 101, 4);

-- Tạo báo cáo bán hàng tổng quan: Viết truy vấn kết hợp cả 3 bảng để hiển thị id_don_hang, ten_sp, ten_ncc, và so_luong.
SELECT
    CTDH.id_don_hang,
    SP.ten_sp,
    NCC.ten_ncc,
    CTDH.so_luong
FROM
    ChiTietDonHang AS CTDH
INNER JOIN
    SanPham AS SP ON CTDH.id_sp = SP.id_sp
INNER JOIN
    NhaCungCap AS NCC ON SP.id_ncc = NCC.id_ncc;
-- Phân tích một nhà cung cấp cụ thể: Dựa trên báo cáo trên, lọc ra tất cả các giao dịch chỉ liên quan đến nhà cung cấp 'Vinamilk'.
SELECT
    CTDH.id_don_hang,
    SP.ten_sp,
    NCC.ten_ncc,
    CTDH.so_luong
FROM
    ChiTietDonHang AS CTDH
INNER JOIN
    SanPham AS SP ON CTDH.id_sp = SP.id_sp
INNER JOIN
    NhaCungCap AS NCC ON SP.id_ncc = NCC.id_ncc
WHERE
    NCC.ten_ncc = N'Vinamilk';
-- Xác định sản phẩm chủ lực: Sửa đổi truy vấn ở nhiệm vụ 2, sắp xếp kết quả theo so_luong bán ra giảm dần. Điều này giúp xác định sản phẩm nào của Vinamilk đang được bán với số lượng lớn nhất trong các giao dịch.
SELECT
    CTDH.id_don_hang,
    SP.ten_sp,
    NCC.ten_ncc,
    CTDH.so_luong
FROM
    ChiTietDonHang AS CTDH
INNER JOIN
    SanPham AS SP ON CTDH.id_sp = SP.id_sp
INNER JOIN
    NhaCungCap AS NCC ON SP.id_ncc = NCC.id_ncc
WHERE
    NCC.ten_ncc = N'Vinamilk'
ORDER BY
    CTDH.so_luong DESC; -- Sắp xếp để thấy sản phẩm bán chạy nhất theo dòng đơn hàng
    
-- sesson 6
CREATE TABLE KhachHang (
    id_kh INT PRIMARY KEY,
    ho_ten NVARCHAR(100),
    kenh_dang_ky NVARCHAR(50),
    id_nguoi_gioi_thieu INT
);

INSERT INTO KhachHang (id_kh, ho_ten, kenh_dang_ky, id_nguoi_gioi_thieu) VALUES
(1, N'An', 'Facebook Ads', NULL),
(2, N'Bình', N'Chi nhánh', NULL),
(3, N'Cường', N'Bạn bè giới thiệu', 1),
(4, N'Dũng', 'Google Ads', NULL),
(5, N'Giang', N'Bạn bè giới thiệu', 2),
(6, N'Hương', N'Bạn bè giới thiệu', 1);

-- Xác định nguồn gốc của người giới thiệu: Viết truy vấn `SELF JOIN` để tạo báo cáo gồm 3 cột: `NguoiDuocGioiThieu`, `NguoiGioiThieu`, và `KenhCuaNguoiGioiThieu`.
SELECT
    NGT.ho_ten AS NguoiDuocGioiThieu,
    GT.ho_ten AS NguoiGioiThieu,
    GT.kenh_dang_ky AS KenhCuaNguoiGioiThieu
FROM
    KhachHang AS NGT -- NguoiDuocGioiThieu (Bên trái)
INNER JOIN
    KhachHang AS GT ON NGT.id_nguoi_gioi_thieu = GT.id_kh; -- NguoiGioiThieu (Bên phải)
-- Phân tích hiệu quả của kênh 'Facebook Ads': Từ báo cáo trên, hãy lọc để chỉ hiển thị những khách hàng mới được giới thiệu bởi những người mà ban đầu đến từ kênh 'Facebook Ads'. Báo cáo này giúp đánh giá ROI của kênh Facebook không chỉ qua khách hàng trực tiếp mà còn qua khách hàng gián tiếp.
SELECT
    NGT.ho_ten AS NguoiDuocGioiThieu,
    GT.ho_ten AS NguoiGioiThieu,
    GT.kenh_dang_ky AS KenhCuaNguoiGioiThieu
FROM
    KhachHang AS NGT
INNER JOIN
    KhachHang AS GT ON NGT.id_nguoi_gioi_thieu = GT.id_kh
WHERE
    GT.kenh_dang_ky = 'Facebook Ads';
-- Phân tích hiệu quả của kênh 'Chi nhánh': Tương tự, hãy viết một truy vấn khác để chỉ hiển thị những khách hàng mới được giới thiệu bởi những người mà ban đầu đến từ kênh 'Chi nhánh'.
SELECT
    NGT.ho_ten AS NguoiDuocGioiThieu,
    GT.ho_ten AS NguoiGioiThieu,
    GT.kenh_dang_ky AS KenhCuaNguoiGioiThieu
FROM
    KhachHang AS NGT
INNER JOIN
    KhachHang AS GT ON NGT.id_nguoi_gioi_thieu = GT.id_kh
WHERE
    GT.kenh_dang_ky = N'Chi nhánh';
    
