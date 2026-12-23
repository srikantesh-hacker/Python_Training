
use TMS_DB;
go

-- 1. inner join
select l.learner_name, e.enrollment_id, e.enrollment_date
from learner l inner join enrollment e on l.learner_id = e.learner_id;

-- 2. join and group by
select c.course_name, count(e.enrollment_id) as total_enrollments
from course c join batch b on c.course_id = b.course_id left join enrollment e on b.batch_id = e.batch_id group by c.course_name;

-- 3. equi join
select b.batch_name, t.trainer_name
from batch b, trainer t where b.trainer_id = t.trainer_id;

-- 4. self join
select b1.batch_name as first_batch, b2.batch_name as second_batch, b1.course_id
from batch b1 join batch b2 on b1.course_id = b2.course_id and b1.batch_id < b2.batch_id;

-- 5. single-row subquery
select course_name, course_fee from course
where course_fee > (select avg(course_fee) from course);

-- 6. in operator
select learner_id, learner_name from learner
where learner_id in (select learner_id from enrollment);

-- 7. not exists
select l.learner_id, l.learner_name from learner l
where not exists (select 1 from enrollment e where e.learner_id = l.learner_id);

-- 8. subquery
select l.learner_name, a.assessment_name, a.score from learner l join enrollment e 
on l.learner_id = e.learner_id join assessment_score a on e.enrollment_id = a.enrollment_id
where a.score > (select avg(score) from assessment_score);

-- 9. nested subquery
select course_id, course_name, course_fee from course
where course_fee = (select max(course_fee) from course where course_fee = (select max(course_fee) from course));
