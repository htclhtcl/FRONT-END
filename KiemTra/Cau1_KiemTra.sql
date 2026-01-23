-- nguyễn xuân quang - 1871020480
-- cau 1 Câu 1. Viết truy vấn tìm những nhân viên có lương cao hơn lương trung bình của phòng ban đó.
SELECT NV.MANV, NV.TENNV, NV.LUONG, NV.PHG
FROM dbo.NHANVIEN AS NV
WHERE NV.LUONG > (
    SELECT AVG(NV2.LUONG)
    FROM dbo.NHANVIEN AS NV2
    WHERE NV2.PHG = NV.PHG
);
