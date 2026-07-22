--“ак как таблицу competitions ты изначально создал под пользователем SYS,
-- то –едактор и „итатель идут "в гости" к SYS, чтобы посмотреть таблицу.

select * from SYS.competitions;

delete from SYS.competitions;