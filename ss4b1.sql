create schema ss4b1;
create table ss4b1.students (
    id serial primary key,
    name varchar(50),
    age int,
    major varchar(50),
    gpa decimal(3,2)
);
insert into ss4b1.students (name, age, major, gpa) values
('An', 20, 'CNTT', 3.5),
('Bình', 21, 'Toán', 3.2),
('Cường', 22, 'CNTT', 3.8),
('Dương', 20, 'Vật Lý', 3.0),
('Em', 21, 'CNTT', 2.9);
insert into ss4b1.students (name, age, major, gpa) values ('Hùng', 23, 'Hóa Học', 3.4);
update ss4b1.students set gpa = 3.6 where name = 'Bình';
delete from ss4b1.students where gpa < 3.0;
select name, major from ss4b1.students order by gpa desc;
select distinct name from ss4b1.students where major = 'CNTT';
select * from ss4b1.students where gpa between 3.0 and 3.6;
select * from ss4b1.students where name ilike 'c%';
select * from ss4b1.students order by name asc limit 3;