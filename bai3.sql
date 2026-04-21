-- COUNT(*) : đếm tổng số đơn theo user_id
-- Muốn đếm riêng đơn CANCELLED dùng:
-- CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END
-- rồi SUM(...)  chỉ cộng những dòng thỏa điều kiện
-- CASE WHEN lọc từng dòng
-- SUM cộng lại → ra số đơn bị hủy

-- B1: lấy dữ liệu từ bảng Bookings
-- B2: gom nhóm theo user_id
-- B3: dùng COUNT(*) để tính tổng số đơn của mỗi user
-- B4: dùng SUM + CASE WHEN để chỉ đếm các đơn có status = 'CANCELLED'
-- B5: dùng HAVING để lọc:
--  + tổng đơn >= 10
--  + số đơn bị hủy > 5

SELECT 
    user_id,
    COUNT(*) AS total_orders,
    SUM(CASE 
	WHEN status = 'CANCELLED' THEN 1 
    ELSE 0 
	END) AS cancelled_orders
FROM Bookings
GROUP BY user_id
HAVING 
COUNT(*) >= 10
AND 
SUM(CASE 
            WHEN status = 'CANCELLED' THEN 1 
            ELSE 0 
END) > 5;