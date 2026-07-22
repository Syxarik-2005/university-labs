select *
from competitions;

alter table competitions add DURATION_STR varchar2(50);

update competitions set duration_str = '120' where competition_id=1;
update competitions set duration_str = '95' where competition_id=2;
update competitions set duration_str = '105' where competition_id=3;
update competitions set duration_str = '80' where competition_id=4;
update competitions set duration_str = '110' where competition_id=5;
update competitions set duration_str = '90' where competition_id=6;

commit;

select *
from competitions;

--alter table competitions modify duration_str number;

alter table competitions add DURATION_NUM NUMBER;

update competitions set duration_num=to_number(duration_str);
commit;

select *
from competitions;

--alter table competitions drop column duration_str; Oracle запрещает удалять колонки из таблиц, которые принадлежат системному пользователю (SYS)

CREATE TABLE COMPETITIONS_TEMP AS SELECT COMPETITION_ID, COMPETITION_NAME, COMPETITION_DATE, TRACK_ID, TICKET_PRICE, DURATION_NUM AS DURATION FROM COMPETITIONS;
--DROP TABLE COMPETITIONS; защита целостности базы данных (идёт внешний ключ в results)

CREATE TABLE COMPETITIONS_TEMP AS 
SELECT 
    COMPETITION_ID, 
    COMPETITION_NAME, 
    COMPETITION_DATE, 
    TRACK_ID, 
    TICKET_PRICE, 
    DURATION_NUM AS DURATION 
FROM COMPETITIONS;

drop table competitions CASCADE CONSTRAINTS; --удаляет все ограничения ссылочной целостности

ALTER TABLE COMPETITIONS_TEMP RENAME TO COMPETITIONS;
ALTER TABLE COMPETITIONS ADD CONSTRAINT PK_COMPETITION PRIMARY KEY (COMPETITION_ID);

SELECT * FROM COMPETITIONS;


























CREATE TABLE COMPETITIONS_TEMP AS 
SELECT 
    COMPETITION_ID, 
    COMPETITION_NAME, 
    COMPETITION_DATE, 
    TRACK_ID, 
    TICKET_PRICE 
  --  DURATION_NUM AS DURATION 
FROM COMPETITIONS;

drop table competitions CASCADE CONSTRAINTS;

ALTER TABLE COMPETITIONS_TEMP RENAME TO COMPETITIONS;

SELECT * FROM COMPETITIONS;

