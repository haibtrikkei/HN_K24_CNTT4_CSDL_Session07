use db_k24_cntt04_session05;

select * from classes;
select * from students;

-- Hiển thị số sinh viên của mỗi lớp học, thông tin gồm:
-- Mã lớp, tên lớp, số sinh viên
-- C1: Truy vấn join thông thường
select c.class_id, c.class_name, count(s.stu_id) as 'Total students'
from classes c left join students s on c.class_id = s.class_id
group by c.class_id, c.class_name;

-- C2: Sử dụng truy vấn lồng
select class_id, class_name, (select count(stu_id) from students
where class_id = classes.class_id) as 'Total students' from classes;

-- ---------------------------------------------
select * from customers;
select * from orders;

-- o	Lấy danh sách khách hàng đã từng đặt đơn hàng
select * from customers where id in (select distinct customer_id from orders);

-- Mở rộng: Đưa thêm thông tin tổng số đơn hàng của mỗi khách hàng
-- C1: join thông thường
select c.*,count(od.id) as 'Total orders' from customers c
join orders od on c.id = od.customer_id
group by c.id;

-- C2: Truy vấn lồng
select *, (select count(id) from orders where customer_id = customers.id)
as 'Total orders' from customers;


-- --------------------------------
select *, (select sum(total_amount) from orders where customer_id = customers.id)
as 'Total money' from customers 
where id in(
	select customer_id from orders 
	group by customer_id
	having sum(total_amount) = (
		select max(Total_money) from (
		select sum(total_amount) as Total_money from orders
		group by customer_id) t)
);

-- ----------------------------------
-- Cách 2: Đơn giản, hay làm
-- Với yêu cầu: Lấy thông tin khách hàng có tổng số tiền mua hàng nhiều nhất
select c.*, sum(total_amount) as 'Total Money'
from customers c join orders od on c.id = od.customer_id
group by c.id
having sum(total_amount) = (
	select sum(total_amount) from orders
    group by customer_id
    order by sum(total_amount) desc
    limit 0
);



