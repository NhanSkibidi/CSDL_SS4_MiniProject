create database hoc_online;
use hoc_online;
-- TẠO BẢNG SINH VIÊN
create table Students(
	studentId int primary key auto_increment,
    fullNameStudent varchar(50) not null,
    dateOfBirth date,
    email varchar(50) not null unique
);
-- THÊM MỚI 5 SINH VIÊN
insert into Students(fullNameStudent, dateOfBirth, email)
values ('Nguyễn Văn An', '2004-03-15', 'an01@gmail.com'),
	   ('Trần Thị Bình', '2003-07-22', 'binh02@gmail.com'),
	   ('Lê Hoàng Nam', '2004-11-08', 'nam03@gmail.com'),
	   ('Phạm Thu Trang', '2005-01-30', 'trang04@gmail.com'),
	   ('Đỗ Minh Quân', '2003-09-12', 'quan05@gmail.com');
-- TẠO BẢNG GIẢNG VIÊN
create table Instructor(
	instructorId int primary key auto_increment,
    fullNameInstructor varchar(50) not null,
    email varchar(50) not null unique
);
-- THÊM MỚI 5 GIẢNG VIÊN
insert into Instructor(fullNameInstructor, email)
values ('Nguyễn Văn Hùng', 'hung01@gmail.com'),
	   ('Trần Thị Lan', 'lan02@gmail.com'),
	   ('Lê Minh Tuấn', 'tuan03@gmail.com'),
	   ('Phạm Thu Hà', 'ha04@gmail.com'),
       ('Đỗ Quang Khải', 'khai05@gmail.com');
-- TẠO BẢNG KHÓA HỌC
create table Course(
	courseId int primary key auto_increment,
    fullNameCourse varchar(50) not null,
	courseDescription text,
    sessionCount int check( sessionCount > 0),
    instructorId int not null,
    foreign key (instructorId) references Instructor(instructorId)
);
-- THÊM MỚI 5 KHÓA HỌC
insert into Course(fullNameCourse, courseDescription, sessionCount, instructorId)
values ('Java Cơ Bản', 'Khóa học lập trình Java từ cơ bản đến nâng cao', 20, 1),
	   ('SQL Database', 'Học thiết kế và truy vấn cơ sở dữ liệu SQL', 18, 2),
	   ('Python Ứng Dụng', 'Lập trình Python cho người mới bắt đầu', 22, 3),
	   ('Web Frontend', 'HTML, CSS, JavaScript xây dựng giao diện web', 25, 4),
	   ('Cấu Trúc Dữ Liệu', 'Thuật toán và cấu trúc dữ liệu căn bản', 15, 5);
-- TẠO BẢNG ĐĂNG KÝ KHÓA HỌC
create table Enrollment(
	studentCountId int,
	foreign key (studentCountId) references Students(studentId),
    courseId int,
    foreign key (courseId) references Course(courseId),
    dateCount date default (current_date)
);
-- THÊM DỮ LIỆU ĐĂNG KÝ KHÓA HỌC
insert into Enrollment(studentCountId, courseId)
values (1, 1),
	   (1, 3),
	   (2, 2),
	   (3, 1),
	   (4, 4),
	   (5, 5),
	   (2, 3),
	   (3, 2);
-- TẠO BẢNG ĐIỂM
create table Score(
	studentIdCount int ,
    foreign key (studentIdCount) references Students(studentId),
    courseId int,
    foreign key (courseId) references Course(courseId),
    midtermScore decimal(4,2) not null check (midtermScore >= 0 and midtermScore <= 10),
    finalScore decimal(4,2) not null check (finalScore >= 0 and finalScore <= 10)
);
-- THÊM DỮ LIỆU ĐIỂM CHO SINH VIÊN
insert into Score(studentIdCount, courseId, midtermScore, finalScore)
values (1, 1, 8.50, 9.00),
	   (1, 3, 7.75, 8.25),
	   (2, 2, 6.50, 7.00),
	   (3, 1, 9.00, 9.50),
	   (4, 4, 8.00, 8.75),
	   (5, 5, 7.25, 7.80),
	   (2, 3, 6.75, 7.50),
	   (3, 2, 8.25, 8.90);
update Students set email = 'an.new@gmail.com' where studentId = 3;
update Course set courseDescription = 'Khóa học Java cập nhật thêm JDBC và Spring Boot' where courseId = 1;
update Score set finalScore = 9.50 where studentIdCount = 2 and courseId = 3;
delete from Score where studentIdCount = 2 and courseId = 3;
select*from Students;
select*from Instructor;
select*from Course;
select*from Enrollment;
select*from Score;