create database collabspacedb;
use collabspacedb;

create table users (
    userid int identity(1,1) primary key,
    firstname nvarchar(50),
    lastname nvarchar(50),
    email nvarchar(100) unique
);

create table documents (
    documentid int identity(1,1) primary key,
    title nvarchar(150),
    ownerid int,
    createdat datetime2, foreign key (ownerid) references users(userid)
);

create table sessions (
    sessionid int identity(1,1) primary key,
    documentid int,
    userid int,
    connectedat datetime2,
    lastseenat datetime2,
    status nvarchar(20) default 'active',
    foreign key (documentid) references documents(documentid),
    foreign key (userid) references users(userid)
);

create table edit_operations (
    operationid bigint identity(1,1) primary key,
    documentid int,
    sessionid int,
    optype nvarchar(10),
    positionindex int,
    content nvarchar(500),
    appliedat datetime2,
    foreign key (documentid) references documents(documentid),
    foreign key (sessionid) references sessions(sessionid)
);

create index idx_document_appliedat
on edit_operations(documentid, appliedat);

create table document_snapshots (
    snapshotid int identity(1,1) primary key,
    documentid int,
    snapshotcontent nvarchar(max),
    takenat datetime2,

    foreign key (documentid) references documents(documentid)
);

select * from users;
select * from documents;
select * from sessions;
select * from edit_operations;
select * from document_snapshots;

select table_name
from information_schema.tables
where table_type = 'base table';

insert into users (firstname, lastname, email)
values
('arun', 'kumar', 'arun@gmail.com'),
('priya', 'sharma', 'priya@gmail.com'),
('rahul', 'verma', 'rahul@gmail.com'),
('divya', 'ravi', 'divya@gmail.com'),
('karthik', 'rajan', 'karthik@gmail.com'),
('meena', 'devi', 'meena@gmail.com'),
('sanjay', 'kumar', 'sanjay@gmail.com'),
('ananya', 'das', 'ananya@gmail.com'),
('vijay', 'raj', 'vijay@gmail.com'),
('neha', 'singh', 'neha@gmail.com');

select * from users;

insert into documents (title, ownerid, createdat)
values
('project proposal', 1, '2026-01-01 09:00:00'),
('meeting notes', 2, '2026-01-02 10:00:00'),
('research paper', 3, '2026-01-03 11:00:00'),
('technical report', 4, '2026-01-04 12:00:00'),
('design document', 5, '2026-01-05 13:00:00'),
('project plan', 6, '2026-01-06 14:00:00'),
('user manual', 7, '2026-01-07 15:00:00'),
('system analysis', 8, '2026-01-08 16:00:00'),
('final report', 9, '2026-01-09 17:00:00'),
('testing document', 10, '2026-01-10 18:00:00');

select * from documents;

insert into sessions
(documentid, userid, connectedat, lastseenat, status)
values
(1, 1, '2026-01-01 09:10:00', '2026-01-01 09:30:00', 'active'),
(2, 2, '2026-01-02 10:10:00', '2026-01-02 10:30:00', 'active'),
(3, 3, '2026-01-03 11:10:00', '2026-01-03 11:30:00', 'active'),
(4, 4, '2026-01-04 12:10:00', '2026-01-04 12:30:00', 'active'),
(5, 5, '2026-01-05 13:10:00', '2026-01-05 13:30:00', 'active'),
(6, 6, '2026-01-06 14:10:00', '2026-01-06 14:30:00', 'active'),
(7, 7, '2026-01-07 15:10:00', '2026-01-07 15:30:00', 'active'),
(8, 8, '2026-01-08 16:10:00', '2026-01-08 16:30:00', 'active'),
(9, 9, '2026-01-09 17:10:00', '2026-01-09 17:30:00', 'active'),
(10, 10, '2026-01-10 18:10:00', '2026-01-10 18:30:00', 'active');

select * from sessions;
with numbers as (
    select
        row_number() over (order by a.n, b.n) as rn
    from (values
        (1), (2), (3), (4), (5),
        (6), (7), (8), (9), (10),
        (11), (12), (13), (14), (15),
        (16), (17), (18), (19), (20)
    ) as a(n)
    cross join (values
        (1), (2), (3), (4), (5),
        (6), (7), (8), (9), (10)
    ) as b(n)
)
insert into edit_operations
(documentid, sessionid, optype, positionindex, content, appliedat)
select
    ((rn - 1) % 10) + 1,
    ((rn - 1) % 10) + 1,
    case
        when rn % 2 = 0 then 'insert'
        else 'delete'
    end,
    rn,
    concat('edit operation ', rn),
    dateadd(second, rn, '2026-01-01 09:00:00')
from numbers;

select count(*) as total_operations
from edit_operations;

insert into document_snapshots
(documentid, snapshotcontent, takenat)
values
(1, 'snapshot of project proposal', '2026-01-01 10:00:00'),
(2, 'snapshot of meeting notes', '2026-01-02 11:00:00'),
(3, 'snapshot of research paper', '2026-01-03 12:00:00'),
(4, 'snapshot of technical report', '2026-01-04 13:00:00'),
(5, 'snapshot of design document', '2026-01-05 14:00:00'),
(6, 'snapshot of project plan', '2026-01-06 15:00:00'),
(7, 'snapshot of user manual', '2026-01-07 16:00:00'),
(8, 'snapshot of system analysis', '2026-01-08 17:00:00'),
(9, 'snapshot of final report', '2026-01-09 18:00:00'),
(10, 'snapshot of testing document', '2026-01-10 19:00:00');

select * from document_snapshots;

select 'users' as table_name, count(*) as total_rows from users
union all
select 'documents', count(*) from documents
union all
select 'sessions', count(*) from sessions
union all
select 'edit_operations', count(*) from edit_operations
union all
select 'document_snapshots', count(*) from document_snapshots;

select table_name
from information_schema.tables
where table_type = 'base table';

select * from users;

use collabspacedb;

select db_name() as current_database;

select
    documents.documentid,
    documents.title,
    users.firstname,
    users.lastname
from documents
inner join users
    on documents.ownerid = users.userid;

select
    d.documentid,
    d.title,
    u.firstname,
    u.lastname
from documents as d
inner join users as u
    on d.ownerid = u.userid;

select
    u.userid,
    u.firstname,
    d.title
from users as u
left join documents as d
    on u.userid = d.ownerid;

select
    u.firstname,
    d.title
from documents as d
right join users as u
    on d.ownerid = u.userid;

select
    u.firstname,
    d.title
from users as u
full outer join documents as d
    on u.userid = d.ownerid;

select
    d.title,
    u.firstname,
    s.sessionid,
    s.status
from documents as d
inner join users as u
    on d.ownerid = u.userid
inner join sessions as s
    on s.documentid = d.documentid;

select top 10
    eo.operationid,
    d.title,
    eo.optype,
    eo.content,
    s.status
from edit_operations as eo
inner join documents as d
    on eo.documentid = d.documentid
inner join sessions as s
    on eo.sessionid = s.sessionid
order by eo.operationid;