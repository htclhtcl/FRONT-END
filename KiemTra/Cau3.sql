-- nguyên xuân quang-1871020480
/*Câu 3. Trong bảng PHANCONG, thường xuyên có truy vấn:
SELECT MA_NVIEN, SUM(THOIGIAN)
FROM PHANCONG
WHERE MADA = 20
GROUP BY MA_NVIEN;
− Đề xuất chỉ mục Clustered và NonClustered phù hợp.
− Giải thích: Nếu tạo chỉ mục sai, việc truy vấn sẽ bị ảnh hưởng thế nào */


--1TẠO CLUSTERED INDEX
CREATE CLUSTERED INDEX IX_PhanCong_MADA
ON PHANCONG(MADA);
GO

-- 2️⃣ TẠO NONCLUSTERED INDEX
CREATE NONCLUSTERED INDEX IX_PhanCong_MaNV_Thoigian
ON PHANCONG(MA_NVIEN)
INCLUDE (THOIGIAN);
GO
