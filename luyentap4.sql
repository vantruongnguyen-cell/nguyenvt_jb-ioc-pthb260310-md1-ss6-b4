-- Tạo bảng mới
create table OrderInfo(
	id serial primary key,
	customer_id int,
	order_date date,
	total numeric(10,2),
	status varchar(20)
);

-- 1. Thêm 5 đơn hàng mẫu với tổng tiền khác nhau
insert into OrderInfo (customer_id, order_date, total, status) values
(1, '2024-10-10', 550000.50, 'Completed'),
(2, '2024-09-12', 200000.00, 'Pending'),
(3, '2024-11-15', 99000.99, 'Completed'),
(1, '2024-12-18', 300000.75, 'Cancelled'),
(4, '2024-10-20', 450000.00, 'Completed');

-- 2. Truy vấn đơn hàng có tổng tiền lớn hơn 500,000
select * from OrderInfo
	where total > 500000;

-- 3. Truy vấn các đơn hàng có ngày đặt trong tháng 10 năm 2024
select * from OrderInfo
	where order_date between '2024-10-01' and '2024-10-31';

-- 4. Liệt kê các đơn hàng có trạng thái khác Completed
select * from OrderInfo
	where status != 'Completed';

-- 5. Lấy 2 đơn hàng mới nhất
select * from OrderInfo
order by order_date desc
limit 2;
-- 6. Thử nghiệm dùng join.
select c.name, o.order_date, o.total, o.status
from OrderInfo o
join Customer c on o.customer_id = c.id
order by o.order_date desc
limit 2;