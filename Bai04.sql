CREATE DATABASE SS05_BAI04;
USE SS05_BAI04;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    cancel_reason ENUM('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG', 'HOAN_THANH'),
    created_at DATETIME
);

INSERT INTO Orders (cancel_reason, created_at) VALUES 
('KHACH_HUY', '2026-05-01 10:00:00'),
('HOAN_THANH', '2026-05-01 11:00:00'),
('BOM_HANG', '2026-05-02 09:00:00'),
('QUAN_DONG_CUA', '2026-05-03 15:30:00');

SELECT * FROM Orders
WHERE cancel_reason = 'KHACH_HUY'
   OR cancel_reason = 'QUAN_DONG_CUA'
   OR cancel_reason = 'KHONG_CO_TAI_XE'
   OR cancel_reason = 'BOM_HANG';

SELECT * FROM Orders 
WHERE cancel_reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');

-- Giải pháp 1: dùng or, viết dài dòng, lặp lạp nhiều, nếu dài thì khó bảo trì.
-- Giải pháp 2: dùng in, ngắn gọn, dễ đọc, dễ mở rộng và tối ưu hơn về mặt hiệu năng.