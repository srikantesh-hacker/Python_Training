use TMS_Data;

select column_name
from information_schema.columns
where table_name = 'Learner'
order by ordinal_position;

select l.Learner_ID, l.Learner_Name, e.Enrollment_ID, e.Enrollment_Date
from Learner l inner join Enrollment e on l.Learner_ID = e.Learner_ID;

select l.Learner_ID, l.Learner_Name, e.Enrollment_ID, e.Enrollment_Date 
from Learner l inner join Enrollment e on l.Learner_ID = e.Learner_ID;

select column_name from information_schema.columns where table_name = 'learner' order by ordinal_position;

select table_name, column_name from information_schema.columns where table_name in ('learner', 'enrollment', 'course', 'batch', 'trainer', 'attendance') 
order by table_name, ordinal_position;

select column_name from information_schema.columns where table_name = 'enrollment' order by ordinal_position;

select column_name from information_schema.columns where table_name = 'attendance' order by ordinal_position;

select column_name from information_schema.columns where table_name = 'course' order by ordinal_position;

select column_name from information_schema.columns where table_name = 'batch' order by ordinal_position;

select column_name from information_schema.columns where table_name = 'trainer' order by ordinal_position;

select l.learner_id, l.learner_name, c.course_name, b.batch_name, e.enrollment_id, e.enrollment_date from learner l inner join enrollment e 
on l.learner_id = e.learner_id inner join course c on e.course_id = c.course_id inner join batch b on e.batch_id = b.batch_id;

select c.course_id, c.course_name, count(e.enrollment_id) as total_enrollments from course c left join enrollment e on c.course_id = e.course_id 
group by c.course_id, c.course_name;

select l.learner_id, l.learner_name, l.email, l.city from learner l left join enrollment e on l.learner_id = e.learner_id where e.enrollment_id is null;

select l.learner_id, l.learner_name from learner l where not exists (select 1 from enrollment e where e.learner_id = l.learner_id);

insert into Learner (Learner_ID, Learner_Name, Email, Age, City)
values (106, 'sample learner 1', 'sample1@gmail.com', 21, 'coimbatore'), (107, 'sample learner 2', 'sample2@gmail.com', 22, 'chennai');

select Learner_ID, Learner_Name from Learner where Learner_ID in (106, 107);

select l.Learner_ID, l.Learner_Name, l.Email, l.City from Learner l left join Enrollment e on l.Learner_ID = e.Learner_ID where e.Enrollment_ID is null;

select l.Learner_ID, l.Learner_Name, e.Enrollment_ID, a.Attendance_Date, a.
Status from Attendance a inner join Enrollment e on a.Enrollment_ID = e.Enrollment_ID inner join Learner l on e.Learner_ID = l.Learner_ID;

select l.Learner_ID, l.Learner_Name, sum(case when a.Status = 'present' then 1 else 0 end) as total_present, 
sum(case when a.Status = 'absent' then 1 else 0 end) as total_absent, count(a.Attendance_ID) as total_attendance from Learner l 
inner join Enrollment e on l.Learner_ID = e.Learner_ID left join Attendance a on e.Enrollment_ID = a.Enrollment_ID group by l.Learner_ID, l.Learner_Name;

select l.learner_id, l.learner_name, sum(case when a.status = 'present' then 1 else 0 end) as total_present, 
sum(case when a.status = 'absent' then 1 else 0 end) as total_absent, count(a.attendance_id) as total_attendance 
from learner l left join enrollment e on l.learner_id = e.learner_id left join attendance a on e.enrollment_id = a.enrollment_id group by l.learner_id, l.learner_name;

select * from learner;

select * from enrollment;

select * from attendance;

select * from assessment_score;