create database hackathon;
use hackathon;

create table patients (
	patient_id varchar(100) primary key,
    full_name varchar(100) not null,
    dob date not null,
    gender enum('Male', 'Female',  'Other'),
    phone varchar(15) not null unique,
    address varchar(200) not null
);

create table doctors (
	doctor_id varchar(10) primary key,
    full_name varchar(100) not null,
    specialization varchar(50) not null,
    years_of_experience int check (years_of_experience  >= 0),
    consultation_fee decimal(10,2) not null, check (consultation_fee >=  0)
);

create table appointments (
	appointment_id int primary key auto_increment,
    patient_id varchar(10),
    doctor_id varchar(10),
    appointment_date timestamp not null,
    status enum('Scheduled', 'Completed', 'Cancelled'),

	foreign key (patient_id) references patients(patient_id),
    foreign key (doctor_id) references doctors(doctor_id)
);

create table payment (
	payment_id int primary key auto_increment,
    appointment_id int unique,
    payment_method varchar(50) not null,
    payment_date timestamp default current_timestamp,
    amount decimal(10,2) not null check (amount >= 0),
    
    foreign key (appointment_id) references appointments(appointment_id)
);

INSERT INTO patients (patient_id,full_name,dob,gender,phone,address) VALUES
('P001','Nguyen Van An','1995-03-15','Male','0912345678','Hanoi, Vietnam'),
('P002','Tran Thi Binh','1998-07-22','Female','0923456789','Ho Chi Minh, Vietnam'),
('P003','Le Minh Chau','2000-12-05','Other','0934567890 ','Da Nang, Vietnam'),
('P004','Pham Hoang Duc','1987-09-10','Male','0945678901 ','Can Tho, Vietnam'),
('P005','Vu Thi Hoa','1992-01-28','Female','0956789012 ','Hai Phong, Vietnam'),
('P006','Vu Thi Lan','1993-02-28','Female','0956789013 ','Hai Duong, Vietnam'),
('P007','Vu Thi Huong','1994-03-30','Female','0956789014 ','Nam Dinh, Vietnam'),
('P008','Vu Thi Nhai','1995-04-30','Female','0956789015 ','Tien Quang, Vietnam'),
('P009','Vu Thi Cuc','1996-05-28','Female','0956789016 ','Quang Binh, Vietnam');

INSERT INTO doctors (doctor_id ,full_name,specialization ,years_of_experience ,consultation_fee) VALUES
('D001','Nguyen Van Minh', 'Nội', 10, 500),
('D002','Tran Thi Lan', 'Ngoại', 15, 700),
('D003','Le Hoang Nam', 'Nhi', 8, 400),
('D004','Pham Quang Huy', 'Tim mạch', 20, 900),
('D005','Vu Thi Mai', 'Da liễu', 5, 350),
('D006','Nguyen Thanh Tung', 'Thần kinh', 12, 800),
('D007','Do Minh Khoa', 'Chấn thương', 7, 450),
('D008','Bui Ngoc Anh', 'Sản khoa', 18, 850),
('D009','Dinh Quang Huy', 'Não', 19, 850);

INSERT INTO appointments (patient_id, doctor_id, appointment_date, status) VALUES
('P001', 'D001', '2025-03-01 08:00:00', 'Completed'),
('P002', 'D002', '2025-03-01 09:30:00', 'Completed'),
('P003', 'D003', '2025-03-02 10:00:00', 'Scheduled'),
('P004', 'D004', '2025-03-02 14:00:00', 'Completed'),
('P005', 'D005', '2025-03-02 15:30:00', 'Cancelled'),
('P006', 'D006', '2025-03-02 15:31:00', 'Cancelled'),
('P007', 'D007', '2025-03-02 15:32:00', 'Completed'),
('P008', 'D008', '2025-03-02 15:33:00', 'Cancelled'),
('P009', 'D009', '2025-03-02 15:34:00', 'Completed');

INSERT INTO payment (appointment_id, payment_method, payment_date, amount) VALUES
(1,'Cash', '2025-03-01 08:45:00', 500),
(2,'Credit Card', '2025-03-01 10:00:00', 700),
(4,'Bank Transfer', '2025-03-02 15:00:00', 900),
(7,'Credit Card', '2025-03-04 11:00:00', 700),
(9,'Cash', '2025-03-05 14:00:00', 850);

-- Cập nhật thông tin bệnh nhân
UPDATE patients set phone = '0999888777' where patient_id = 'P003';
-- Thay đổi bác sĩ D001
UPDATE doctors set years_of_experience = (years_of_experience + 1),consultation_fee = (consultation_fee + (consultation_fee * 0.2)) where doctor_id = 'D001';

-- Xóa dữ liệu có điều kiện
delete from appointments where status = 'Cancelled';

-- Liệt kê danh sách các bác sĩ gồm: doctor_id, full_name, specialization có số năm  kinh nghiệm (years_of_experience) trên 5 năm. 
select doctor_id, full_name,specialization from doctors where years_of_experience > 5;
-- Lấy thông tin patient_id, full_name, phone của những bệnh nhân có tên chứa từ  khóa "Nguyen"
select patient_id, full_name, phone from patients where full_name like '%Nguyen%';

-- Hiển thị danh sách tất cả các lịch hẹn gồm: appointment_id, appointment_date,  status. Kết quả sắp xếp theo ngày khám (appointment_date) tăng dần.
select appointment_id, appointment_date, status from appointments order by appointment_date asc;

-- Lấy thông tin 3 bản ghi đầu tiên trong bảng Payments có phương thức thanh toán là  'Cash'.
select * from payment 
where payment_method = 'Cash'
limit 3;

-- Hiển thị thông tin gồm mã bác sĩ (doctor_id) và tên bác sĩ (full_name) từ bảng  Doctors, bỏ qua 1 bản ghi đầu tiên và lấy 3 bản ghi tiếp theo (LIMIT và OFFSET)
select doctor_id, full_name from doctors
limit 3 offset 1;

-- Lấy thông tin chi tiết các bác sĩ (doctor_id, full_name, consultation_fee) có phí khám  cao hơn phí khám trung bình của tất cả các bác sĩ. 
SELECT doctor_id, full_name, consultation_fee
FROM doctors
WHERE consultation_fee > (
    SELECT AVG(consultation_fee)
    FROM doctors
);

-- Hiển thị danh sách lịch hẹn gồm: appointment_id, patient_name (từ bảng Patients), doctor_name (từ bảng Doctors) và status. Chỉ lấy những lịch hẹn có trạng thái là 'Completed'.
SELECT 
    a.appointment_id,
    p.full_name AS patient_name,
    d.full_name AS doctor_name,
    a.status
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
WHERE a.status = 'Completed';
-- Liệt kê tất cả các bác sĩ trong hệ thống gồm: doctor_id, full_name và appointment_id tương ứng. Kết quả phải bao gồm cả những bác sĩ chưa từng được đặt lịch khám nào.
SELECT 
    d.doctor_id,
    d.full_name,
    a.appointment_id
FROM doctors d
LEFT JOIN appointments a 
    ON d.doctor_id = a.doctor_id;

-- Tính tổng doanh thu (SUM(amount)) theo từng phương thức thanh toán (payment_method). Kết quả hiển thị 2 cột: payment_method và Total_Revenue.	
SELECT 
    payment_method,
    SUM(amount) AS Total_Revenue
FROM payment
GROUP BY payment_method;
-- Thống kê số lượng lịch hẹn của mỗi bác sĩ. Hiển thị doctor_id, full_name và Total_Appointments. Chỉ hiện những bác sĩ có từ 2 lịch hẹn trở lên.
SELECT 
    d.doctor_id,
    d.full_name,
    COUNT(a.appointment_id) AS Total_Appointments
FROM doctors d
JOIN appointments a 
    ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.full_name
HAVING COUNT(a.appointment_id) >= 2;




