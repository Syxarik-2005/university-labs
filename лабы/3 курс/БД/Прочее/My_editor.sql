insert into SYS.competitions (competition_id, competition_name, ticket_price)
values (999, 'Test Grand Prix', 150);
commit;

select * 
from SYS.competitions 
where competition_id=999;

update SYS.competitions
set ticket_price =500
where competition_id = 999;
commit;

select * 
from SYS.competitions 
where competition_id=999;

delete from SYS.competitions where competition_id=999;
commit;

select * 
from SYS.competitions 
where competition_id=999;