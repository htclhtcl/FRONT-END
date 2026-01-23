--nguyênx xuân quang-1871020480
USE [QLDA]
GO

-- Kiểm tra và xóa hàm cũ nếu tồn tại
IF OBJECT_ID('fSoThanNhan') IS NOT NULL
    DROP FUNCTION fSoThanNhan;
GO

-- Tạo hàm Scalar-Valued Function (trả về 1 giá trị)
CREATE FUNCTION fSoThanNhan(@MaNV nvarchar(9))
RETURNS INT
AS
BEGIN
    DECLARE @SoLuong INT;

    -- Đếm số lượng thân nhân (dòng dữ liệu) có MA_NVIEN tương ứng
    SELECT @SoLuong = COUNT(TENTN)
    FROM THANNHAN
    WHERE MA_NVIEN = @MaNV;

    RETURN @SoLuong;
END
GO

SELECT dbo.fSoThanNhan('005') AS SoLuongThanNhan;