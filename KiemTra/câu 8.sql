--nguyên xuân quang-1871020480
-- 1. Khai báo các biến để lưu trữ dữ liệu
DECLARE @MaPHG INT;
DECLARE @TenPHG NVARCHAR(15);
DECLARE @SoNhanVien INT;
DECLARE @SoDuAn INT;
DECLARE @OutputMessage NVARCHAR(200);

-- 2. Khai báo CURSOR để duyệt bảng PHONGBAN
DECLARE PhongBanCursor CURSOR FOR
    SELECT MAPHG, TENPHG
    FROM PHONGBAN;

-- 3. Mở CURSOR
OPEN PhongBanCursor;

-- 4. Lấy (FETCH) hàng đầu tiên
FETCH NEXT FROM PhongBanCursor INTO @MaPHG, @TenPHG;

-- 5. Bắt đầu vòng lặp WHILE, lặp khi @@FETCH_STATUS = 0 (lấy dữ liệu thành công)
WHILE @@FETCH_STATUS = 0
BEGIN
    -- 6. LOGIC XỬ LÝ CHO MỖI HÀNG (MỖI PHÒNG BAN)
    
    -- Đếm số nhân viên cho phòng ban hiện tại
    SELECT @SoNhanVien = COUNT(MANV)
    FROM NHANVIEN
    WHERE PHG = @MaPHG;

    -- Đếm số dự án cho phòng ban hiện tại
    SELECT @SoDuAn = COUNT(MADA)
    FROM DEAN
    WHERE PHONG = @MaPHG;

    -- In kết quả ra tab "Messages"
    SET @OutputMessage = N'Phòng: ' + @TenPHG + 
                         N' - Số NV: ' + CAST(@SoNhanVien AS NVARCHAR(10)) +
                         N' - Số Dự án: ' + CAST(@SoDuAn AS NVARCHAR(10));
    PRINT @OutputMessage;

    -- 7. Lấy hàng tiếp theo
    FETCH NEXT FROM PhongBanCursor INTO @MaPHG, @TenPHG;
END; -- Kết thúc vòng lặp

-- 8. Đóng và Hủy CURSOR
CLOSE PhongBanCursor;
DEALLOCATE PhongBanCursor;
GO