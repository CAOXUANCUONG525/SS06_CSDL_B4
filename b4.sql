/*
Đề xuất Đa giải pháp (Luồng tư duy)
- Cách 1 : gom tất cả đơn rồi mới lọc trong HAVING
=>Vấn đề: vẫn phải xử lý cả đơn hủy/lỗi rồi mới loại bỏ.
- Cách 2 : loại bỏ dữ liệu Không cần thiết ngay từ WHERE

2. So sánh hiệu năng
Cách 1:
Database phải:
	Đọc toàn bộ dữ liệu (kể cả đơn hủy/lỗi)
	Gom nhóm trên tập dữ liệu lớn
	Tính toán nhiều hơn (SUM, AVG có điều kiện)
→ → Tốn CPU (tính toán) + RAM (lưu nhóm tạm)
Cách 2:
Database:
	Lọc ngay từ đầu → dữ liệu đầu vào nhỏ hơn rất nhiều
	GROUP BY trên tập dễ lấy ra
→ Giảm mạnh chi phí tính toán + bộ nhớ
*/
-- Cách 2 tối ưu hơn
SELECT hotel_id
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING COUNT(*) >= 50
   AND AVG(total_price) > 3000000;
   