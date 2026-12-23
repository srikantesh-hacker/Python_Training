create database tms_practicedb;
use tms_practicedb;

create table learner(learner_id int primary key,
  learner_name varchar(100) not null,
  email varchar(100) unique,
  age int check (age >18),
  city varchar(50));

insert into learner
(learner_id, learner_name, email, age, city)
values
(1, 'arun', 'arun@gmail.com', 22, 'jodhpur'),
(2, 'akash', 'akash@gmail.com', 26, 'chennai'),
(3, 'priya', 'priya@gmail.com', 24, 'jodhpur'),
(4, 'anitha', 'anitha@gmail.com', 28, 'coimbatore'),
(5, 'rahul', 'rahul@gmail.com', 30, 'bangalore');

select * from learner;

select learner_name, city from learner;

select * from learner where city = 'jodhpur';

select * from learner where age > 25;

select * from learner where learner_name like 'a%';

update learner set city = 'hyderabad' where learner_id = 1;

update learner set age = 27 where learner_id = 2;

delete from learner where learner_id = 5;

select * from learner;

select * from learner order by age desc ;
truncate table learner;
