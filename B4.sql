-- BÀI GIẢI SQL – VINH DANH KHÁCH SẠN

-- Yêu cầu:
-- Lấy hotel_id thỏa:
-- + Có ít nhất 50 đơn COMPLETED
-- + Doanh thu trung bình mỗi đơn > 3,000,000

-- Cách 1: Lọc trễ (không tối ưu)
SELECT hotel_id
FROM orders
GROUP BY hotel_id
HAVING 
    SUM(status = 'COMPLETED') >= 50
    AND AVG(total_price) > 3000000;

-- - GROUP toàn bộ dữ liệu (kể cả CANCELLED, FAILED...)
-- - Tốn tài nguyên không cần thiết
-- - Không phù hợp khi dữ liệu lớn

-- Cách 2: Lọc sớm (khuyến nghị)

SELECT hotel_id
FROM orders
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING 
    COUNT(*) >= 50
    AND AVG(total_price) > 3000000;

-- Giải thích:
-- - WHERE lọc trước → giảm dữ liệu
-- - GROUP BY chỉ xử lý phần cần thiết
-- - COUNT(*) đếm số đơn thành công
-- - AVG(total_price) tính doanh thu trung bình

-- So sánh hiệu năng
-- Cách 1: xử lý toàn bộ dữ liệu rồi mới loại bỏ → chậm
-- Cách 2: lọc trước rồi mới xử lý → nhanh hơn rõ rệt

-- Kết luận
-- Nên dùng WHERE để lọc sớm
-- HAVING chỉ dùng để lọc sau khi đã GROUP
-- Nguyên tắc: giảm dữ liệu càng sớm càng tốt