create database employees
use employees

create table Employees (
ID      int primary key,
Absent  int,
Engage  int,
Perf    int,
[Exit]    int
)

insert into Employees (ID, Absent, Engage, Perf, [Exit]) values
(1,  2,  80, 4, 0),
(2,  5,  70, 3, 0),
(3,  10, 60, 2, 1),
(4,  3,  78, 4, 0),
(5,  8,  65, 3, 0),
(6,  12, 50, 2, 1),
(7,  1,  85, 5, 0),
(8,  7,  68, 3, 0),
(9,  15, 45, 2, 1),
(10, 4,  75, 4, 0);


-- 1 barcha xodimlarni ko'rish
select * from Employees


-- 2 o'rtacha absent va engage qiymatini hisoblash
select avg(Absent) as AvgAbsent, avg(Engage) as AvgEngage
from Employees


-- 3 risk darajalarini aniqlash
select ID, Absent, Engage, Perf, [Exit], 
case 
when Absent > 7 and Engage< 65 then 'high risk'
else 'low risk'
end as riskDarajasi
from Employees
where Absent>7 and Engage<65
order by Absent desc, Engage asc


-- 4 Productivity Index ni hisoblash
select ID, Absent, Engage, Perf, [Exit], ((Engage * 0.5)+ (Perf*10*0.3)-(Absent * 0.2)) as ProductivityIndex
from Employees
order by ProductivityIndex desc