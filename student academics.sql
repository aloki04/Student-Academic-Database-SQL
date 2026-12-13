create database student_db;
use student_db;
create table student(id int auto_increment primary key,
                     name varchar(30) not null,
                     age int,
                     email varchar(30) unique,
                     place varchar(30),
                     mark int check (mark <= 100),
                     gender enum ("female","male","others"));
insert into student(name,age,email,place,mark,gender) values ("arya","30","arya@gmail.com","palakkad","100","female");
insert into student(name,age,email,place,mark,gender) values("rahul",24,"rahul@gmail.com","kochi",95,"male"),
                                                             ("anjali",22,"anjali@gmail.com","thrissur",89,"female"),
                                                             ("nithin",26,"nithin@gmail.com","calicut",78,"male"),
                                                             ("meera",23,"meera@gmail.com","kannur",91,"female"),
                                                             ("akhil",25,"akhil@gmail.com","kottayam",84,"male");                                                               
alter table student rename to academics;
select * from academics;                   
select count(*) from academics;
select count(*) from academics where gender = "female";
select count(*) as female_count from academics where gender = "female";
select sum(mark) as total_marks from academics;
select count(*) from academics where mark > 80;
select avg(age) as mean_age from academics;
select avg(mark) as avg_male_mark from academics where gender = "male";
select max(mark) from academics;
select min(mark) from academics;
select name,mark from academics order by mark desc limit 1;
select name,mark from academics where mark = (select max(mark) from academics );
select name,mark from academics order by mark asc limit 1;
select name,mark from academics where mark=(select min(mark) from academics);
select name ,mark from academics where mark > (select avg(mark) from academics);
select name from academics where name like "a%";
select name from academics where name like "%a";