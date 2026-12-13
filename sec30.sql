update transactions
set bal=bal-50
where name='alyson';

update transactions
set bal=bal+50
where name='nira';

create table accountss(
id serial primary key,
name varchar(20) not null,
balance integer not null

)

insert into accountss(name,balance) values
('nira',100),('alyson',100);

begin;
update accountss
set balance=balance-50
where name='alyson'

select * from accountss;

update accountss
set balance=balance+50
where name='nira'

commit;

UPDATE accountss set balance=100;

select *from ahgbbbhjhij;
select * from accountss; --give eror

