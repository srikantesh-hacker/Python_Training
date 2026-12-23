USE master;
GO

ALTER DATABASE TMS_Data
SET MULTI_USER
WITH ROLLBACK IMMEDIATE;
GO
use TMS_Data;
select * from Learner

exec sp_help Learner

select * from Trainer;

exec sp_help Trainer;

select * from course;

exec sp_help Course;

select * from batch;

exec sp_help batch;

select * from Attendance;

exec sp_help Attendance;

select * from Assessment_Score;

exec sp_help Assessment_Score;

select Learner_Name , UPPER(Learner_Name) As Upper_name from Learner;
select Learner_Name , Lower(Learner_Name) As Upper_name from Learner;
select Learner_Name , len(Learner_Name) As Name_length from Learner;
select CONCAT(Learner_Name,City) as details from Learner;

select Learner_name, SUBSTRING(Learner_Name,2, 5) as part_of_name from Learner;

select LTRIM (RTRIM(Learner_Name)) as updated_name from Learner;

select GETDATE() as current_date_time

select Enrollment_ID, Enrollment_Date,Year(Enrollment_Date) as en_year,Month(Enrollment_Date) as en_month from Enrollment;

select Course_Name, Fee, ROUND(Fee*0.18,2) as GST_Amount,CEILING(fee*1.18) as Round_Total from Course;

Select Learner_Name, ISNULL(City,'Unknown') as City from Learner;

Select Learner_Name, ISNULL(City,'Not Provided') as City from Learner;

select COUNT(*) as Total_learners from Learner;

Select AVG(Age) as Average_age,MIN(Age) as Minimum_Age, Max(Age) as Maximum_Age from Learner;

select Course_ID, Count(*) as Total_Enrollments from Enrollment group by Course_ID;

select Course_ID, Count(*) as Total_Enrollments from Enrollment group by Course_ID having count(*) > 1;

select L.Learner_ID, L.Learner_Name, E.Enrollment_ID
from Learner L inner join Enrollment E on L.Learner_ID=E.Learner_ID;

select L.Learner_Name, E.Enrollment_ID 
from Learner L Left join Enrollment E on L.Learner_ID = E.Learner_ID;

select L.Learner_Name, E.Enrollment_ID
from Learner L Right join Enrollment E on L.Learner_ID=E.Learner_ID;

select L.Learner_Name, C.Course_Name
from Learner L Cross join Course C

select C.Course_Name, Count(E.Enrollment_ID) As Total_enrollments from Course C Left join Enrollment E on C.Course_ID=E.Course_ID group by C.Course_Name;

use TMS_Data;

select
    column_name,
    data_type
from information_schema.columns
where table_name = 'Learner'
order by ordinal_position;

select * from Course;

SELECT Course_Name, Fee
FROM Course
WHERE Fee = (SELECT MAX(Fee) FROM Course);

SELECT Course_Name, Fee
FROM   Course
WHERE  Fee >= (SELECT AVG(Fee) FROM Course);

insert into Learner values(109,'bhavi','b@gmail.com',38,'bali');

SELECT Learner_ID, Learner_Name
FROM dbo.Learner
ORDER BY Learner_ID;

INSERT INTO Learner
(Learner_ID, Learner_Name)
VALUES
(108, 'sample learner 3');

select * from Enrollment;
select * from Learner;


select * from Enrollment where Learner_ID!=(select Learner_ID from Learner where Age>30);

SELECT *
FROM Learner AS L
WHERE NOT (
    SELECT 1
    FROM Enrollment AS E
    WHERE E.Learner_ID = L.Learner_ID
);

--- part A--
select course_id, course_name, fee
from course
where fee > (select avg(fee) from course);

select learner_id, learner_name, age, city
from learner
where age = (select max(age) from learner);

select *
from assessment_score
where score > (select avg(score) from assessment_score);


--- part B---
select learner_id, learner_name, email
from learner
where learner_id in (
    select distinct learner_id
    from enrollment
    where learner_id is not null
);

select course_id, course_name, fee
from course
where course_id in (
    select distinct course_id
    from enrollment
    where course_id is not null
);

select learner_id, learner_name
from learner as l
where not exists (
    select 1
    from enrollment as e
    where e.learner_id = l.learner_id
);

select learner_id, learner_name
from learner
where learner_id not in (
    select learner_id
    from enrollment
    where learner_id is not null
);


---part c ---
select l.learner_id, l.learner_name
from learner as l
where exists (
    select 1
    from enrollment as e
    where e.learner_id = l.learner_id
);

select c.course_id, c.course_name, c.fee
from course as c
where not exists (
    select 1
    from enrollment as e
    where e.course_id = c.course_id
);

 --- part D ---

select course_id, course_name, fee
from course
where fee > any (
    select fee
    from course
    where fee is not null
);

select c.course_id, c.course_name, c.fee
from course as c
where c.fee > all (
    select otherc.fee
    from course as otherc
    where otherc.course_id <> c.course_id
      and otherc.fee is not null
);


--- part e ---

select distinct l.learner_id, l.learner_name
from learner as l
join enrollment as e
    on e.learner_id = l.learner_id
where e.course_id in (
    select course_id
    from course
    where fee = (select max(fee) from course)
);

select table_name, column_name
from information_schema.columns
where table_name in ('learner', 'course', 'enrollment', 'batch', 'attendance', 'assessment_score')
order by table_name, ordinal_position;

exec sp_help enrollment;
exec sp_help assessment_score;
exec sp_help attendance;



select c.course_id, c.course_name, c.fee
from course as c
where not exists (
    select 1
    from enrollment as e
    join batch as b
        on b.batch_id = e.batch_id
    where b.course_id = c.course_id
);

select
    c.course_id,
    c.course_name,
    a.assessment_name,
    a.score
from course c
join enrollment e
    on c.course_id = e.course_id
join assessment_score a
    on e.enrollment_id = a.enrollment_id
where a.score = (
    select max(a2.score)
    from assessment_score a2
    join enrollment e2
        on a2.enrollment_id = e2.enrollment_id
    where e2.course_id = c.course_id
);

select
    l.learner_id,
    l.learner_name,
    count(a.attendance_id) as attendance_count
from learner l
left join enrollment e
    on l.learner_id = e.learner_id
left join attendance a
    on e.enrollment_id = a.enrollment_id
group by l.learner_id, l.learner_name
having count(a.attendance_id) > (
    select avg(attendance_count * 1.0)
    from (
        select
            l2.learner_id,
            count(a2.attendance_id) as attendance_count
        from learner l2
        left join enrollment e2
            on l2.learner_id = e2.learner_id
        left join attendance a2
            on e2.enrollment_id = a2.enrollment_id
        group by l2.learner_id
    ) as attendance_summary
);

select
    c.course_id,
    c.course_name,
    isnull(d.total_enrollments, 0) as total_enrollments
from course c
left join (
    select
        course_id,
        count(*) as total_enrollments
    from enrollment
    group by course_id
) as d
    on c.course_id = d.course_id;

with trainer_batch_counts as (
    select
        t.trainer_id,
        t.trainer_name,
        count(b.batch_id) as total_batches
    from trainer t
    left join batch b
        on t.trainer_id = b.trainer_id
    group by t.trainer_id, t.trainer_name
)
select
    trainer_id,
    trainer_name,
    total_batches
from trainer_batch_counts
where total_batches > (
    select avg(total_batches * 1.0)
    from trainer_batch_counts
);
-- Business Requirement:- Display Learner names and their enrollment IDs--
select L.Learner_ID,L.Learner_Name,E.Enrollment_ID,E.Enrollment_Date
from Learner L Inner join Enrollment E on L.Learner_ID=E.Learner_ID;

--Business Requirement:- Display each enrolllemnt with its course name and fee--
select E.Enrollment_ID, E.Learner_ID, C.Course_Name, C.Fee
from Enrollment E inner join Course C on E.Course_ID=C.Course_ID;

-- Batch and assigned trainer
select B.Batch_ID, B.Batch_Name, T.Trainer_Name
from Batch B inner join Trainer T on B.Trainer_ID = T.Trainer_ID;

--Display enrollment IDs and attendance dates and status
select E.Enrollment_ID, E.Learner_ID, A.Attendance_Date, A.Status from
Enrollment E inner join Attendance A on E.Enrollment_ID=A.Attendance_ID;

-- Display Learner name, course name and enrollment date
select L.Learner_Name, C.Course_Name, E.Enrollment_Date
from Learner L inner join Enrollment E on L.Learner_ID=E.Learner_ID
inner join Course C on E.Course_ID= C.Course_ID

--Find batches for same course
select * from Batch;

insert into Batch values(104,'Python Full Stack',1,1);

select B1.Batch_Name as First_Batch, B2.Batch_Name as Second_Batch, B1.Course_ID from Batch B1 inner join
Batch B2 on B1.Course_ID=B2.Course_ID where B1.Batch_ID<B2.Batch_ID;

--batches assigned to same trainer
select B1.Batch_Name as Batch_1,B2.Batch_Name as Batch_2,B1.Trainer_ID from Batch B1
inner join Batch B2 on B1.Trainer_ID=B2.Trainer_ID where B1.batch_ID<B2.Batch_ID;


--- compare course fees--
select c1.course_name as first_course, c1.fee as first_fee, c2.course_name as second_course, c2.fee as second_fee
from course c1 join course c2 on c1.fee > c2.fee;


--- courses having fee grater than average--
select course_name, fee from course where fee > (select avg(fee) from course);


--- course having max fees---
select course_name, fee from course where fee = (select max(fee) from course);

--- Find the lowest  scoring assesment
select assessment_name, score from assessment_score
where score = (select min(score) from assessment_score);

--- Learners older then the average age
select * from learner
where age > (select avg(age) from learner);

select Learner_ID, Learner_Name from Learner where Learner_ID IN (select Learner_ID from Enrollment);

select Course_ID,Course_Name from Course where Course_ID Not In
(select Course_ID from Enrollment );

select * from Course;
insert into Course values(4,'web development',40,25000);

--In,Exists,Any
--find learners enrolled in python or java courses

select * from learner where learner_id in
(select learner_id from enrollment where course_id in
(select course_id from course where course_name in ('Python Foundation','Java Full Stack')));
------

--- learners enrolled---
select L.Learner_ID,L.Learner_Name from Learner L
where Exists (select 1 from Enrollment E where E.Learner_ID=L.Learner_ID);

--- leaners not enrolled ---
select L.Learner_ID,L.Learner_Name from Learner L
where not Exists (select 1 from Enrollment E where E.Learner_ID=L.Learner_ID);

--- courses having no enrollment --
select * from course c
where not exists (select 1 from enrollment e where e.course_id = c.course_id);

--- Any  ---
select Course_name, Fee from Course where fee>
Any(select Fee from Course where Course_Name<>'Python Foundation');

/* Part A – Equi Join
Display learner name, learner ID, enrollment ID and enrollment date.
Display course name, course fee and enrollment ID.
Display batch name along with the assigned trainer name.
Display learner name, course name and trainer name using multiple table joins.
Part B – Self Join
Find pairs of batches running under the same course.
Find pairs of batches assigned to the same trainer.
Part C – Single-row and Multi-row Subqueries
Find courses whose fees are greater than the average course fee.
Find learners whose age is greater than the average age of all learners.
Find learners who have enrolled in at least one course using the IN operator.
Find courses that have no enrollment records using NOT EXISTS.
Part D – ANY and ALL
Find courses whose fees are greater than the fee of at least one other course using ANY.
Find the most expensive course using ALL.
Part E – Nested and Correlated Subqueries
Find learners enrolled in the highest-fee course.
Find learners whose assessment scores are greater than the overall average assessment score.
Find trainers handling more batches than the average number of batches per trainer.
Bonus Challenge
Find learners who have never attended any class.
Hint: Use NOT EXISTS with the Enrollment and Attendance tables.*/

--- part A---

select l.learner_name, l.learner_id, e.enrollment_id, e.enrollment_date
from learner l
join enrollment e on l.learner_id = e.learner_id;

select c.course_name, c.fee, e.enrollment_id
from course c
join enrollment e on c.course_id = e.course_id;

select b.batch_name, t.trainer_name
from batch b
join trainer t on b.trainer_id = t.trainer_id;

select l.learner_name, c.course_name, t.trainer_name
from learner l
join enrollment e on l.learner_id = e.learner_id
join course c on e.course_id = c.course_id
join batch b on e.batch_id = b.batch_id
join trainer t on b.trainer_id = t.trainer_id;

--- Part B ---

select b1.batch_name, b2.batch_name
from batch b1
join batch b2 on b1.course_id = b2.course_id
where b1.batch_id < b2.batch_id;

select b1.batch_name, b2.batch_name
from batch b1
join batch b2 on b1.trainer_id = b2.trainer_id
where b1.batch_id < b2.batch_id;

--- Part C ---

select * from course
where fee > (select avg(fee) from course);

select * from learner
where age > (select avg(age) from learner);

select * from learner
where learner_id in (select learner_id from enrollment);

select * from course c
where not exists
(select 1 from enrollment e where e.course_id = c.course_id);

--- Part D ---

select * from course c
where fee > any
(select fee from course where course_id <> c.course_id);

select * from course where fee >= all (select fee from course);

select * from course where fee = (select max(fee) from course);
select * from enrollment where course_id in (select course_id from course where fee = (select max(fee) from course));
select * from learner where learner_id in (select learner_id from enrollment 
where course_id in (select course_id from course where fee = (select max(fee) from course)));

select distinct l.* from learner l join enrollment e on l.learner_id=e.learner_id join assessment_score a 
on e.enrollment_id=a.enrollment_id where a.score > (select avg(score) from assessment_score);

select trainer_id, count(*) total_batches from batch group by trainer_id 
having count(*) > (select avg(cnt*1.0) from (select count(*) cnt from batch group by trainer_id) x);

select * from learner l where not exists (select 1 from enrollment e 
join attendance a on e.enrollment_id=a.enrollment_id where e.learner_id=l.learner_id);

select c.course_name, e.learner_id
from course c left join enrollment e on c.course_id = e.course_id;

select distinct l.* from learner l
join enrollment e on l.learner_id=e.learner_id
join assessment_score a on e.enrollment_id=a.enrollment_id
where a.score > (select avg(score) from assessment_score);

select trainer_id, count(*) as total_batches from batch
group by trainer_id
having count(*) > (select avg(cnt*1.0) from (select count(*) cnt from batch group by trainer_id) x);

select * from learner l
where not exists (select 1 from enrollment e
join attendance a on e.enrollment_id=a.enrollment_id
where e.learner_id=l.learner_id);

select course_id, count(*) as total from enrollment group by course_id
having count(*) > (select avg(cnt * 1.0) from (select count(*) as cnt from enrollment group by course_id) t);

select C.Course_ID, C.Course_Name,count(E.Enrollment_ID) as Total_Enrollments
from Course C left join Enrollment E on C.Course_ID=E.Course_ID
Group by C.Course_ID, C.Course_Name having
COUNT(E.Enrollment_ID)>(select AVG(CAST(TotalCount as decimal(10,2)))
from (select count(E2.Enrollment_ID) as TotalCount from Course C2 left join
Enrollment E2 on C2.Course_ID=E2.Course_ID group by C2.Course_ID) as CourseCounts);

--- with CTE_Name as (
---    select columns from Table_Name)
---select * from CTE_Name

with LearnerSummary as (
    select Learner_ID, count(*) as Total_Courses from Enrollment group by Learner_ID)
select * from LearnerSummary;

with CourseWiseEnrollment as (
    select C.Course_ID, C.Course_Name, count(E.Enrollment_ID)
    as Total_enrollments from Course C left join Enrollment E
    on C.Course_ID = E.Course_ID group by C.Course_ID, C.Course_Name
)
select * from CourseWiseEnrollment order by Total_enrollments DESC;