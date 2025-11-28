create database CompanyDB;
use CompanyDB;

create table Employees(
employee_id INT primary key auto_increment,
employee_name VARCHAR(100) not null,
email VARCHAR(100) unique not null,
salary DECIMAL(10, 2) check(salary>0),
department VARCHAR(50)
);

create table projects(
project_id INT primary key auto_increment,
project_name VARCHAR(100) not null,
budget DECIMAL(15, 2),
start_date DATE
);

create table Assignments(
assignment_id INT primary key auto_increment,
employee_id INT,
foreign key (employee_id) references employees( employee_id),
project_id INT,
foreign key (project_id) references projects(project_id),
hours_worked INT default(0),
assignment_date DATE
);
-- Viết các lệnh để thêm dữ liệu mẫu vào 3 bảng
insert into employees( employee_name, email, salary, department) values
('Nguyen Van An', 'an.nguyen@company.com', 15000000, 'Ky Thuat'),
('Tran Thi Binh', 'binh.tran@company.com', 12000000, 'Ke Toan'),
('Le Van Cuong', 'cuong.le@company.com', 18000000, 'Ky Thuat'),
('Pham Thi Dung', 'dung.pham@company.com', 10000000, 'Nhan Su'),
('Hoang Van Em', 'em.hoang@company.com', 20000000, 'Quan Ly'),
('Do Thi Hoa', 'hoa.do@company.com', 11000000, 'Ke Toan'),
('Vu Van Giang', 'giang.vu@company.com', 14000000, 'Ky Thuat'),
('Bui Thi Hang', 'hang.bui@company.com', 9000000, 'Nhan Su'),
('Ngo Van Hung', 'hung.ngo@company.com', 16000000, 'Marketing'),
('Trinh Thi Khoi', 'khoi.trinh@company.com', 13000000, 'Marketing');

insert into projects(project_name, budget, start_date) values
('Xay dung Website', 50000000, '2024-01-01'),
('Phat trien App Mobile', 80000000, '2024-02-01'),
('Kiem toan tai chinh', 20000000, '2024-03-01'),
('Tuyen dung nhan su', 5000000, '2024-04-01'),
('Chien luoc kinh doanh', 30000000, '2024-05-01'),
('Bao tri he thong', 15000000, '2024-06-01'),
('Bao cao thue', 10000000, '2024-07-01'),
('Dao tao noi bo', 5000000, '2024-08-01'),
('Quang cao Facebook', 25000000, '2024-09-01'),
('Nghien cuu thi truong', 15000000, '2024-10-01');

insert into assignments( employee_id, project_id, hours_worked, assignment_date) values
(1, 1, 120, '2024-01-05'),
(2, 3, 50, '2024-03-05'),
(3, 2, 150, '2024-02-05'),
(4, 4, 20, '2024-04-05'),
(5, 5, 80, '2024-05-05'),
(6, 7, 40, '2024-07-05'),
(7, 6, 60, '2024-06-05'),
(8, 8, 10, '2024-08-05'),
(9, 9, 100, '2024-09-05'),
(10, 10, 90, '2024-10-05');
/*Cập nhật mức lương (salary) của nhân viên có tên "Nguyen Van An" thành 17000000*/
set sql_safe_updates=0;
update employees
set salary='17000000'
where employee_name='Nguyen Van An';
/*Cập nhật ngân sách (budget) của dự án "Xay dung Website" gấp đôi giá trị hiện tại.*/
update projects
set budget=budget*2
where project_name='Xay dung Website';
/*Xóa các bản ghi phân công trong bảng Assignments nếu số giờ làm việc (hours_worked) nhỏ hơn hoặc bằng 10.*/
delete from assignments
where hours_worked<=10;
/*Xóa dự án có tên "Dao tao noi bo" khỏi bảng Projects.*/
delete from projects
where project_name='Dao tao noi bo';
/*Lấy ra danh sách nhân viên thuộc phòng ban (department) là "Ke Toan".*/
select*
from employees
where department='ke toan';
/*Lấy ra danh sách các dự án có ngân sách (budget) lớn hơn 20,000,000.*/
select *
from projects
where budget>20000000;
/*Tìm kiếm các nhân viên có email chứa chữ "company.com".*/
select * from employees
where Email like '%company.com';
/*Lấy ra danh sách nhân viên sắp xếp theo lương (salary) giảm dần*/
select*
from employees
order by salary DESC;
/*Lấy ra thông tin của 3 dự án mới nhất.*/
select*
from projects
order by start_date DESC
limit 3;
/*Lấy ra danh sách gồm: Tên nhân viên (employee_name), Phòng ban, Tên dự án (project_name) và Số giờ làm việc.*/
SELECT e.employee_name, e.department, p.project_name, a.hours_worked
FROM Assignments a
JOIN Employees e ON a.employee_id = e.employee_id
JOIN Projects p ON a.project_id = p.project_id;
/*Lấy ra tên dự án và tên nhân viên của những dự án có ngân sách trên 30,000,000.*/
SELECT p.project_name, e.employee_name
FROM Assignments a
JOIN Employees e ON a.employee_id = e.employee_id
JOIN Projects p ON a.project_id = p.project_id
WHERE p.budget > 30000000;
/*Hiển thị tên nhân viên và số giờ làm việc của những người đã làm việc trên 100 giờ.*/
SELECT e.employee_name, a.hours_worked
FROM Assignments a
JOIN Employees e ON a.employee_id = e.employee_id
WHERE a.hours_worked > 100;
/*Hiển thị danh sách các dự án thuộc về nhân viên có chức vụ trong phòng "Ky Thuat".*/
SELECT e.employee_name, p.project_name, a.hours_worked
FROM Assignments a
JOIN Employees e ON a.employee_id = e.employee_id
JOIN Projects p ON a.project_id = p.project_id
WHERE e.department = 'Ky Thuat';
/*Thống kê số lượng nhân viên trong từng phòng ban (department).*/
select department,count(*) as so_luong_nhan_vien
from employees
group by department;
/*Tính tổng mức lương (salary) mà công ty phải trả cho mỗi phòng ban.*/
select department, sum(salary) 
from employees
group by department;
/*Tìm những phòng ban (department) có số lượng nhân viên lớn hơn hoặc bằng 3*/
select department,count(*) as so_luong_nhan_vien
from employees
group by department
having count(*)>=3;
/*Tìm thông tin những nhân viên (employee_name, salary) có mức lương cao nhất công ty.*/
select employee_name, salary
from employees
where salary = (select MAX(salary) from employees);
/*Lấy ra danh sách các dự án chưa có nhân viên nào tham gia.*/


















 






