use TMS_DB;
go

select l.learner_id, l.learner_name, c.course_name, c.course_fee
from learner l
join enrollment e on l.learner_id = e.learner_id
join batch b on e.batch_id = b.batch_id
join course c on b.course_id = c.course_id
where c.course_fee = (select max(course_fee) from course);

select enrollment_id, count(*) as total_present
from attendance
where attendance_status = 'Present'
group by enrollment_id;

select l.learner_name, count(*) as total_present
from learner l join enrollment e on l.learner_id = e.learner_id join attendance a on e.enrollment_id = a.enrollment_id
where a.attendance_status = 'Present' group by l.learner_id, l.learner_name
having count(*) > ( select avg(total) from ( select count(*) as total from learner l2 join enrollment e2 on l2.learner_id = e2.learner_id
join attendance a2 on e2.enrollment_id = a2.enrollment_id where a2.attendance_status = 'Present'group by l2.learner_id) x);

select t.trainer_id, t.trainer_name, count(b.batch_id) as total_batches
from trainer t
left join batch b on t.trainer_id = b.trainer_id
group by t.trainer_id, t.trainer_name
having count(b.batch_id) > (
    select avg(total) from (
        select count(*) as total
        from batch
        group by trainer_id
    ) x
);

select c.course_id, c.course_name, count(distinct e.learner_id) as total_learners
from course c
left join batch b on c.course_id = b.course_id
left join enrollment e on b.batch_id = e.batch_id
group by c.course_id, c.course_name
order by total_learners desc;

select l.learner_id, l.learner_name
from learner l
where not exists (
    select 1 from enrollment e
    join attendance a on e.enrollment_id = a.enrollment_id
    where e.learner_id = l.learner_id
    and a.attendance_status = 'Present'
);

select t.trainer_id, t.trainer_name,
count(distinct b.batch_id) as total_batches,
count(distinct e.learner_id) as total_learners,
avg(s.score) as average_score
from trainer t
left join batch b on t.trainer_id = b.trainer_id
left join enrollment e on b.batch_id = e.batch_id
left join assessment_score s on e.enrollment_id = s.enrollment_id
group by t.trainer_id, t.trainer_name
order by average_score desc;