-- Mã đề 08 
-- Phần I : THIẾT KẾ VÀ KHỞI TẠO CSDL (20 điểm)
-- Câu 1. Tạo CSDL và các bảng (10 điểm)

create database FlightDB;
use FlightDB;
-- Tạo bảng 
create table Passengers(
   passenger_id int primary key auto_increment, 
   passenger_name varchar(100) not null,
   email varchar(100) unique,
   phone varchar(15),
   nationality varchar(50)
);

create table Flights(
   flight_id int auto_increment primary key,
   flight_number varchar(20),
   airline varchar(50),
   departure_city varchar(50),
   arrival_city varchar(50),
   ticket_price decimal(15, 2)
);

create table Bookings(
   booking_id int auto_increment primary key,
   passenger_id int ,
   flight_id int,
   booking_date date,
   seat_number varchar(10),
   foreign key (passenger_id) references Passengers(passenger_id),
   foreign key (flight_id) references Flights(flight_id)
);

-- Câu 2: Thêm dữ liệu (10 điểm)

 insert into Passengers (passenger_name, email, phone, nationality) 
 values
('Nguyen Van An', 'an.nguyen@email.com', '0901111111', 'Viet Nam'),
('Tran Thi Binh', 'binh.tran@email.com', '0902222222', 'Viet Nam'),
('John Smith', 'john.smith@email.com', '0903333333', 'USA'),
('Pham Thi Dung', 'dung.pham@email.com', '0904444444', 'Viet Nam'),
('Lee Min Ho', 'lee.minho@email.com', '0905555555', 'Korea'),
('Do Thi Hoa', 'hoa.do@email.com', '0906666666', 'Viet Nam'),
('Vu Van Giang', 'giang.vu@email.com', '0907777777', 'Viet Nam'),
('Michael Jordan', 'michael.j@email.com', '0908888888', 'USA'),
('Ngo Van Hung', 'hung.ngo@email.com', '0909999999', 'Viet Nam'),
('Trinh Thi Khoi', 'khoi.trinh@email.com', '0910000000', 'Viet Nam');

insert into Flights (flight_number, airline, departure_city, arrival_city, ticket_price) 
values
('VN101', 'Vietnam Airlines', 'Ha Noi', 'TP HCM', 2500000),
('VJ202', 'Vietjet Air', 'Ha Noi', 'Da Nang', 1200000),
('QH303', 'Bamboo Airways', 'TP HCM', 'Phu Quoc', 1800000),
('VN404', 'Vietnam Airlines', 'Da Nang', 'Ha Noi', 2200000),
('VJ505', 'Vietjet Air', 'TP HCM', 'Bangkok', 3000000),
('QH606', 'Bamboo Airways', 'Ha Noi', 'Con Dao', 4500000),
('VN707', 'Vietnam Airlines', 'Can Tho', 'Ha Noi', 2800000),
('VJ808', 'Vietjet Air', 'Hai Phong', 'TP HCM', 1500000),
('QH909', 'Bamboo Airways', 'Ha Noi', 'Nha Trang', 2000000),
('VU001', 'Vietravel Airlines', 'Hue', 'Ha Noi', 1000000);

insert into Bookings (passenger_id, flight_id, booking_date, seat_number) 
values
(1, 1, '2024-02-01', '12A'),
(2, 2, '2024-02-02', '15B'),
(3, 3, '2024-02-03', '01C'),
(4, 4, '2024-02-04', '22D'),
(5, 5, '2024-02-05', '05A'),
(6, 6, '2024-02-06', '10E'),
(7, 7, '2024-02-07', '18F'),
(8, 8, '2024-02-08', '09A'),
(9, 9, '2024-02-09', '11C'),
(10, 10, '2023-12-15', '20D');

-- PHẦN 2: THAO TÁC DỮ LIỆU (DML) - (15 điểm)

-- Câu 3: Cập nhật dữ liệu (10 điểm)

-- Cập nhật giá vé (ticket_price) của chuyến bay có mã "VN101" thành 3000000.
update Flights
set ticket_price = 3000000
where flight_number = 'VN101';

-- Cập nhật số ghế (seat_number) của vé đặt có booking_id = 1 thành "12B".
update Bookings
set seat_number = '12B'
where booking_id = 1;

-- Câu 4: Cập nhật dữ liệu (5 điểm)

-- Xóa các vé đặt trong bảng Bookings có ngày đặt (booking_date) trước ngày '2024-01-01'.
delete from Bookings
where booking_date < '2024-01-01';

-- Xóa chuyến bay có mã (flight_number) là "VU001" khỏi bảng Flights.
delete from Flights
where flight_number = 'VU001';

-- PHẦN 3: TRUY VẤN DỮ LIỆU

-- Câu 5: Truy vấn cơ bản (20 điểm)

-- Lấy ra danh sách các chuyến bay của hãng (airline) là "Vietjet Air".
select * 
from Flights
where airline = 'Vietjet Air';

-- Lấy ra danh sách hành khách có quốc tịch (nationality) là "Viet Nam".
select * 
from Passengers
where nationality = 'Viet Nam';

-- Lấy ra các chuyến bay có giá vé (ticket_price) lớn hơn 2,000,000.
select * 
from Flights
where ticket_price > 2000000;

-- Tìm kiếm các hành khách có tên chứa chữ "Nguyen".
select * 
from Passengers
where passenger_name like '%Nguyen%';

-- Lấy ra thông tin của 5 chuyến bay có giá vé cao nhất (Sắp xếp giảm dần).
select * 
from Flights
order by ticket_price desc
limit 5;

-- Câu 6: Truy vấn nhiều bảng (20 điểm)

-- Lấy ra danh sách gồm: Tên hành khách (passenger_name), Mã chuyến bay (flight_number), Ngày đặt (booking_date) và Số ghế (seat_number).
select p.passenger_name, f.flight_number, b.booking_date, b.seat_number
from Bookings b
join Passengers p on b.passenger_id = p.passenger_id
join Flights f on b.flight_id = f.flight_id;

-- Lấy ra tên hành khách và tên hãng hàng không mà họ đã đặt vé.
select p.passenger_name, f.airline
from Bookings b
join Passengers p on b.passenger_id = p.passenger_id
join Flights f on b.flight_id = f.flight_id;

-- Hiển thị mã chuyến bay và tên hành khách cho các chuyến bay đi đến (arrival_city) là "Ha Noi".
select f.flight_number, p.passenger_name
from Bookings b
join Passengers p on b.passenger_id = p.passenger_id
join Flights f on b.flight_id = f.flight_id
where f.arrival_city = 'Ha Noi';

-- Hiển thị danh sách các chuyến bay của hãng "Vietnam Airlines" và tên hành khách đã đặt vé.
select f.flight_number, p.passenger_name
from Flights f
left join Bookings b on f.flight_id = b.flight_id
left join Passengers p on b.passenger_id = p.passenger_id
where f.airline = 'Vietnam Airlines';

-- Câu 7: Truy vấn gom nhóm (15 điểm)

-- Thống kê số lượng chuyến bay của mỗi hãng hàng không (airline).
select airline, count(*) as total_flights
from Flights
group by airline;

-- Tính tổng doanh thu (ticket_price) của từng hãng hàng không.
select airline, sum(ticket_price) as total_revenue
from Flights
group by airline;

-- Tìm những hãng hàng không (airline) có từ 3 chuyến bay trở lên.
select airline, count(*) as num_flights
from Flights
group by airline
having count(*) >= 3;

-- Câu 8: Truy vấn lồng (10 điểm)

-- Tìm thông tin chuyến bay (flight_number, ticket_price) có giá vé thấp nhất.
select flight_number, ticket_price
from Flights
where ticket_price = (
    select min(ticket_price) 
    from Flights
);

-- Lấy ra danh sách các hành khách chưa đặt vé nào
select * 
from Passengers
where passenger_id not in (
    select passenger_id 
    from Bookings
);














