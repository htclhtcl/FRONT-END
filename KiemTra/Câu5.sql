-- nguyên xuân quang-1871020480
-- 1. Kiểm tra và xóa thủ tục cũ nếu đã tồn tại
IF OBJECT_ID('sp_ThuongPhongBan') IS NOT NULL
    DROP PROCEDURE sp_ThuongPhongBan;
GO

-- 2. Tạo thủ tục lưu trữ
CREATE PROCEDURE sp_ThuongPhongBan
AS
BEGIN
    SET NOCOUNT ON;

    -- CTE (Common Table Expression) để tính Thưởng cho từng nhân viên
    WITH TinhThuongTungNhanVien AS (
        SELECT
            NV.PHG,        -- Mã phòng ban
            NV.LUONG,      -- Lương nhân viên
            -- Áp dụng quy tắc tính Thưởng
            CASE
                -- Lưu ý: LUONG của bạn là FLOAT, cần so sánh cẩn thận
                WHEN NV.LUONG >= 40000 THEN NV.LUONG * 0.10  -- Lương >= 40k -> 10%
                WHEN NV.LUONG >= 30000 THEN NV.LUONG * 0.05  -- 30k <= Lương < 40k -> 5%
                ELSE NV.LUONG * 0.02                         -- Lương < 30k -> 2%
            END AS MucThuong
        FROM
            NHANVIEN NV
    )
    -- Truy vấn chính: Nhóm theo phòng ban và tính tổng
    SELECT
        PB.TENPHG AS [Tên phòng ban],
        CAST(SUM(TT.LUONG) AS DECIMAL(10, 2)) AS [Tổng lương], -- Dùng DECIMAL để định dạng hiển thị tiền tệ
        CAST(SUM(TT.MucThuong) AS DECIMAL(10, 2)) AS [Tổng thưởng]
    FROM
        TinhThuongTungNhanVien TT
    INNER JOIN
        PHONGBAN PB ON TT.PHG = PB.MAPHG -- Nối qua mã phòng ban
    -- Cần GROUP BY để gộp tất cả nhân viên có cùng mã phòng (MAPHG) lại
    GROUP BY
        PB.TENPHG, PB.MAPHG -- Group by cả MAPHG để đảm bảo tính duy nhất, mặc dù chỉ hiển thị TENPHG
    ORDER BY
        PB.MAPHG;

END
GO

-- 3. Thực thi thủ tục lưu trữ
EXEC sp_ThuongPhongBan;