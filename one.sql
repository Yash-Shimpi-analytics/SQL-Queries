Show databases;
Create database university;
use university;

create table students(
    StudentID Int PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    email varchar(50),
    Mo_no varchar(15) not null,
    Marks DECIMAL(10,2) not null,
    City varchar(50),
    subjects varchar(50)
);

INSERT INTO students (StudentID, Name, email, Mo_no, Marks, City, subjects)
VALUES
    (101, 'Aarav Patel', 'aarav.patel@example.com', '9876543210', 88.50, 'Surat', 'Mathematics'),
    (102, 'Priya Sharma', 'priya.sharma@example.com', '9823456789', 92.75, 'Ahmedabad', 'Computer Science'),
    (103, 'Rohan Verma', 'rohan.verma@example.com', '9712345678', 76.20, 'Mumbai', 'Physics'),
    (104, 'Ananya Desai', 'ananya.desai@example.com', '9901234567', 84.00, 'Vadodara', 'Chemistry'),
    (105, 'Kabir Singh', 'kabir.singh@example.com', '9654321098', 69.45, 'Pune', 'Economics'),
    (106, 'Meera Nair', 'meera.nair@example.com', '9845678901', 95.10, 'Bengaluru', 'Data Science'),
    (107, 'Dev Joshi', 'dev.joshi@example.com', '9898765432', 78.80, 'Rajkot', 'English');

select * from students;

-- UPDATE AND DELETE

Update students
set city = "Parola"
where studentID = 106;

select * from students where Studentid = 106;

update students
set marks = 99.99
where name = 'Priya Sharma';

select * from students where name = 'Priya Sharma';

delete from students
where studentID = 107;

select *  from students;

delete from students where city = "rajkot" and name = "dev joshi";
-- id 107 deleted
select * from students;

DESCRIBE Students;  

-- Alter Queries

alter table students add gender varchar(10);
alter table students MODIFY age smallint;
alter TABLE students rename COLUMN Mo_no to Contact;
alter table students drop column age;
alter table students drop column gender;

select * from students limit 3;
select * from students limit 3 offset 2;

-- SQL operators
select * from students where marks between 70 AND 90;
select * from students where city in ("Ahmedabad", "surat");
select * from students where city not in ("Ahmedabad", "surat");
select * from students where name like 'R%';
select * from students where name like '%i';
select * from students where name like '%R%';

select * from students where city is null;
select * from students where city is not null;

-- aggregation function
select count(*) from students;
select sum(marks) from students;
select avg(marks) from students;
select MIN(marks) from students;
select max(marks) from students;
select ROUND(avg(marks), 2) from students;

-- groupby

-- we need to insert some more students for group by query
INSERT INTO students (StudentID, Name, email, contact, Marks, City, subjects)
VALUES
    (108, 'Ishaan Mehta', 'ishaan.mehta@example.com', '9876123450', 81.40, 'Surat', 'Physics'),
    (109, 'Diya Shah', 'diya.shah@example.com', '9823987654', 90.25, 'Surat', 'Computer Science'),
    (110, 'Vihaan Trivedi', 'vihaan.trivedi@example.com', '9712876543', 74.60, 'Ahmedabad', 'Mathematics'),
    (111, 'Kavya Kulkarni', 'kavya.kulkarni@example.com', '9901765432', 86.90, 'Mumbai', 'Data Science'),
    (112, 'Arjun Rao', 'arjun.rao@example.com', '9654654321', 79.30, 'Mumbai', 'Economics'),
    (113, 'Sneha Bhatt', 'sneha.bhatt@example.com', '9845543210', 93.80, 'Ahmedabad', 'Chemistry'),
    (114, 'Yash Parmar', 'yash.parmar@example.com', '9898432109', 67.50, 'Vadodara', 'English');

select * from students;

select city, count(*) as total
from students
group by city;

select city, sum(marks) as total_marks
from students
group by city;

select city, count(*) as total
from students
group by city
having count(*) > 1;



-- subqueries

select * from students where marks > (select avg(marks) from students);
select * from students where city in (select city from students where city = "surat")


Create table students_data(
    studentID int primary key,
    name varchar(50) not null,
    course_id int
);

create table coruses (
    course_id int primary key,
    course_name varchar(50)
);


insert into coruses (course_id, course_name) VALUES
(101, "Python"),
(102, "SQL"),
(103, "EDA"),
(104, "Power BI")