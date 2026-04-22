/*
	- Cơ chế Short-circuit là tìm thấy thì dừng ngay. Hiểu đơn giản với 5 triệu người dùng, mỗi người
    có thể mua hàng nhiều lần, cơ chế này sẽ kiểm tra 1 người đã từng mua hàng hay chưa, chỉ cần đã mua
    hàng sẽ dừng lại hành động truy vấn thông tin của người đó và chuyển sang người mới. Làm tối ưu thời 
    gian xử lý của bộ nhớ.
    - Còn nếu dùng NOT IN khi trả dữ liệu nó sẽ trả đủ số lượng dữ liệu mình lấy kể cả các trường hợp bị
    trùng, khiến phần dữ liệu tốn bộ nhớ để lưu và việc so sánh bị lặp lại
*/
select s.email
from Students s
where not exists(
	select 1
    from Payments p
    where p.student_id = s.student_id
		and p.payment_date >='2024-1-1'
        and p.payment_date <= '2024-12-31'
);