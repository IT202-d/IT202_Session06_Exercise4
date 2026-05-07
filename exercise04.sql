/*
Giải pháp 1 (Bad Practice): Không dùng WHERE, đưa toàn bộ dữ liệu vào GROUP BY rồi mối dùng HAVING để lọc cả trạng thái lẫn
các hàm tổng hợp. Đây là cách làm lãng phí tài nguyên
Giải pháp 2 (Clean Code) : Dùng WHERE loại bỏ ngay các đơn hủy, lỗi từ đầu để thu hẹp tập dữ liệu, sau đó mới GROUP BY và
dùng HAVING để kiểm tra điều kiện số lượng (>= 50) và doanh thu (> 3000000).

Bảng so sánh & đánh giá:

Cách 1 (Lọc trễ bằng HAVING):
RAM: Gánh nặng lớn: Phải chứa hàng triệu đơn hàng lỗi/hủy trong bộ nhớ tạm để chờ gom nhóm.
CPU: Quá tải: phải tính toán COUNT, AVG cho cả các nhóm đơn hàng thất bại rồi mới vứt đi.
DATABASE: chạy chậm, dễ gây nghẽn cổ chai khi dữ liệu lớn. 

Cách 2 (Lọc sớm bằng WHERE) : 
RAM: Nhẹ nhàng: Chỉ lưu trữ những bản ghi thực sự cần thiết
CPU: Tối ưu, chỉ tập trung tính toán tên tập dữ liệu đã tinh lọc, giảm chu kỳ xử lý. 
DATABASE: Tốc độ truy vấn nhanh, tận dụng tốt Index trên cột status. 
*/

-- thực thi code, chọn cách 2 là tối ưu nhất: 
SELECT hotel_id
FROM bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING COUNT(id) >= 50 AND AVG(total_price) >3000000;