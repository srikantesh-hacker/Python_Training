use TMS_Data;

select UPPER(Course_Name) as Upper_Course_Name from Course;

select Course_Name, LEN(Course_Name) as Name_Length from Course;

select Course_Name, Fee, ROUND(Fee * 0.18, 2) as GST_Amount from Course;

select GETDATE() as current_date_time;

select Enrollment_ID, YEAR(Enrollment_Date) as en_year, MONTH(Enrollment_Date) as en_month from Enrollment;

select COUNT(*) as Total_learners from Learner;

select SUM(Fee) as Total_Fee, AVG(Fee) as Average_Fee from Course;

select Course_ID, count(*) as Total_Enrollments from Enrollment group by Course_ID;

select Course_ID, COUNT(*) as Total_Enrollments from Enrollment group by Course_ID having COUNT(*) > 1;

select MAX(Fee) as Maximum_Fee, MIN(Fee) as Minimum_Fee from Course;

select Course_ID, COUNT(*) as Total_Enrollments from Enrollment group by Course_ID having COUNT(*) >= 2;

select l.learner_id, l.learner_name, e.enrollment_id, e.enrollment_date from dbo.learner as l inner join dbo.enrollment as e on l.learner_id = e.learner_id;

select l.learner_name, b.batch_name
from Learner l
inner join Enrollment e
on l.learner_id = e.learner_id
inner join Batch b
on e.batch_id = b.batch_id;

select b.batch_name, c.course_name, t.trainer_name
from Batch b
inner join Course c
on b.course_id = c.course_id
inner join Trainer t
on b.trainer_id = t.trainer_id;

select l.learner_id, l.learner_name, e.enrollment_id
from Learner l
left join Enrollment e
on l.learner_id = e.learner_id;

select c.course_id, c.course_name, b.batch_name
from Course c
left join Batch b
on c.course_id = b.course_id;

select b.batch_name, l.learner_name
from Batch b
left join Enrollment e
on b.batch_id = e.batch_id
left join Learner l
on e.learner_id = l.learner_id;

select b.batch_name,
count(e.learner_id) as Total_Learners
from Batch b
left join Enrollment e
on b.batch_id = e.batch_id
group by b.batch_id, b.batch_name;

select
    l.learner_id,
    l.learner_name,
    a.attendance_date,
    a.status
from attendance a
inner join enrollment e
    on a.enrollment_id = e.enrollment_id
inner join learner l
    on e.learner_id = l.learner_id
where a.status = 'Absent';

select
    c.course_name,
    b.batch_name,
    count(distinct e.learner_id) as total_learners,
    sum(case
        when a.status = 'Present' then 1
        else 0
    end) as total_present,
    sum(case
        when a.status = 'Absent' then 1
        else 0
    end) as total_absent
from batch b
inner join course c
    on b.course_id = c.course_id
left join enrollment e
    on b.batch_id = e.batch_id
left join attendance a
    on e.enrollment_id = a.enrollment_id
group by c.course_name, b.batch_name;


--- problem 1 ----
alter table enrollment
add completion_status varchar(20);

update enrollment
set completion_status = 'completed'
where enrollment_id = 1;

update enrollment
set completion_status = 'in progress'
where enrollment_id = 2;

select top 5
    c.course_id,
    c.course_name,
    count(e.enrollment_id) as completed_learners
from course c
inner join enrollment e
    on c.course_id = e.course_id
where e.completion_status = 'completed'
group by
    c.course_id,
    c.course_name
order by
    completed_learners desc;

--- problem 2----

select
    year(attendance_date) as attendance_year,
    month(attendance_date) as attendance_month,

    count(*) as total_sessions,

    sum(
        case
            when status = 'present' then 1
            else 0
        end
    ) as present_sessions,

    cast(
        100.0 * sum(
            case
                when status = 'present' then 1
                else 0
            end
        ) / nullif(count(*), 0)
        as decimal(5,2)
    ) as attendance_percentage

from attendance

group by
    year(attendance_date),
    month(attendance_date)

order by
    attendance_year,
    attendance_month;

---- problem 3---

with trainerload as
(
    select
        t.trainer_id,
        t.trainer_name,
        count(b.batch_id) as total_batches

    from trainer t

    left join batch b
        on t.trainer_id = b.trainer_id

    group by
        t.trainer_id,
        t.trainer_name
)

select
    trainer_id,
    trainer_name,
    total_batches

from trainerload

where total_batches >
(
    select
        avg(cast(total_batches as decimal(10,2)))
    from trainerload
);

select db_name() as current_database;