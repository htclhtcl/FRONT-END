-- nguyên xuân quang-1871020480
CREATE PROCEDURE sp_DSNV_Phong
    @TenPhong nvarchar(15) -- Tham số đầu vào là Tên Phòng
AS
BEGIN
    SET NOCOUNT ON; -- Tắt thông báo "(x) rows affected"

    -- 1. Kiểm tra xem @TenPhong có tồn tại trong bảng PHONGBAN hay không
    IF NOT EXISTS (SELECT 1 FROM PHONGBAN WHERE TENPHG = @TenPhong)
    BEGIN
        -- 2. Nếu không tồn tại, ném (RAISE) một lỗi rõ ràng và dừng thủ tục
        RAISERROR (N'Lỗi: Tên phòng ban "%s" không tồn tại.', 16, 1, @TenPhong);
        RETURN; -- Dừng thực thi
    END

    -- 3. Nếu tồn tại, thực thi truy vấn chính để trả về danh sách nhân viên
    SELECT
        nv.MANV AS 'Mã NV',
        (nv.HONV + ' ' + nv.TENLOT + ' ' + nv.TENNV) AS 'Họ tên',
        nv.LUONG AS 'Lương',
        (YEAR(GETDATE()) - YEAR(nv.NGSINH)) AS 'Tuổi'
    FROM
        NHANVIEN AS nv
    JOIN
        PHONGBAN AS pb ON nv.PHG = pb.MAPHG
    WHERE
        pb.TENPHG = @TenPhong; -- Lọc theo tên phòng đã cho
END
GO
EXEC sp_DSNV_Phong N'Phòng Kế Toán';
