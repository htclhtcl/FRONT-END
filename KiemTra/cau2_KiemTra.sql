--Câu 2. Tạo VIEW NV_TuoiGan60 hiển thị: Mã NV, Họ tên, Tuổi, Tên phòng ban.
-- Chỉ lấy nhân viên có tuổi từ 55 đến 60.
-- Dựa trên VIEW này, viết truy vấn tìm nhân viên có tuổi cao nhất trong mỗi phòng ban
CREATE VIEW NV_TuoiGan60 AS
SELECT 
    NV.MANV,
    NV.TENNV,
    DATEDIFF(YEAR, NV.NGSINH, GETDATE()) AS TUOI,
    PB.TENPHG AS TENPHONGBAN
FROM dbo.NHANVIEN AS NV
JOIN dbo.PHONGBAN AS PB
    ON NV.PHG = PB.MAPHG
WHERE DATEDIFF(YEAR, NV.NGSINH, GETDATE()) BETWEEN 55 AND 60;

