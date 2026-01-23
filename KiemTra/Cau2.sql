-- nguyên xuân quang -1871020480
--Câu 2. Tạo VIEW NV_TuoiGan60 hiển thị: Mã NV, Họ tên, Tuổi, Tên phòng ban.
-- Chỉ lấy nhân viên có tuổi từ 55 đến 60.
-- Dựa trên VIEW này, viết truy vấn tìm nhân viên có tuổi cao nhất trong mỗi phòng ban
SELECT NV1.MANV, NV1.TENNV, NV1.TUOI, NV1.TENPHONGBAN
FROM NV_TuoiGan60 AS NV1
WHERE NV1.TUOI = (
    SELECT MAX(NV2.TUOI)
    FROM NV_TuoiGan60 AS NV2
    WHERE NV2.TENPHONGBAN = NV1.TENPHONGBAN
);
