use TMS_Data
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