-- nguyên xuân quang-1871020480
CREATE OR ALTER VIEW NV_PhongLuong
AS
SELECT
    (nv.HONV + ' ' + nv.TENLOT + ' ' + nv.TENNV) AS HoTen,
    pb.TENPHG AS TenPhong,
    nv.LUONG AS Luong,
    pb.MAPHG -- Thêm MAPHG để lọc trong Procedure
FROM
    NHANVIEN AS nv
JOIN
    PHONGBAN AS pb ON nv.PHG = pb.MAPHG;
GO

CREATE OR ALTER FUNCTION fNV_LuongTB
(
    @MaPHG INT
)
RETURNS FLOAT -- Trả về kiểu số thực
AS
BEGIN
    DECLARE @LuongTB FLOAT;
    
    -- Tính lương trung bình từ bảng gốc
    SELECT @LuongTB = AVG(LUONG)
    FROM NHANVIEN
    WHERE PHG = @MaPHG;

    RETURN @LuongTB;
END
GO

CREATE OR ALTER PROCEDURE sp_NV_VuotTB
    @MaPHG INT
AS
BEGIN
    -- 1. Gọi Hàm để lấy lương trung bình
    DECLARE @LuongTB_Phong FLOAT;
    SET @LuongTB_Phong = dbo.fNV_LuongTB(@MaPHG);

    -- 2. Dùng VIEW để lấy danh sách
    SELECT HoTen, TenPhong, Luong
    FROM NV_PhongLuong
    WHERE
        MAPHG = @MaPHG -- Lọc đúng phòng
        AND Luong > @LuongTB_Phong; -- Lọc lương cao hơn TB
END
GO

EXEC sp_NV_VuotTB @MaPHG = 5
