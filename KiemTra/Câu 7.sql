--nguyên xuân quang -1871020480
USE [QLDA]
GO

-- Kiểm tra và xóa hàm cũ nếu tồn tại
IF OBJECT_ID('fNV_DeAn') IS NOT NULL
    DROP FUNCTION fNV_DeAn;
GO

-- Tạo hàm Inline Table-Valued Function
CREATE FUNCTION fNV_DeAn(@MaDA INT)
RETURNS TABLE
AS
    RETURN
    (
        SELECT
            NV.MANV,
            -- Kết hợp Họ, Tên lót và Tên thành Họ tên đầy đủ
            HoTen = NV.HONV + ' ' + NV.TENLOT + ' ' + NV.TENNV,
            -- Tính tổng thời gian làm việc trong dự án này
            TongThoiGian = SUM(PC.THOIGIAN)
        FROM
            NHANVIEN NV
        INNER JOIN
            PHANCONG PC ON NV.MANV = PC.MA_NVIEN
        WHERE
            PC.MADA = @MaDA
        -- Bắt buộc GROUP BY để tính tổng thời gian cho mỗi nhân viên
        GROUP BY
            NV.MANV, NV.HONV, NV.TENLOT, NV.TENNV
    );
GO

-- Tìm TOP 1 nhân viên làm nhiều giờ nhất trong dự án 'Cáp quang' (MADA = 20)
SELECT TOP 1
    T.*
FROM
    dbo.fNV_DeAn(20) T -- Gọi hàm với MADA = 20
ORDER BY
    T.TongThoiGian DESC;