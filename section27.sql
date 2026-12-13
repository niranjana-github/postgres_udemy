with recursive countdown(val) as(
select 3 as val
union 
select val-1 from countdown where val>1
)
select* from countdown;