---4
SELECT count(*) FROM d8_exams E WHERE e.subj_id = 14;
SELECT COUNT(DISTINCT SUBJ_ID) FROM d8_exams;
SELECT stud_id, MIN(mark) FROM d8_exams GROUP BY stud_id;
SELECT stud_id, MAX(mark) FROM d8_exams GROUP BY stud_id;
select surname from d8_student where surname like 'С%' group by surname; 
select subj_name, max(semestr) from d8_subject group by subj_name;
select exam_date, count(distinct stud_id) from d8_exams group by exam_date;
select stud_id, avg(mark) from d8_exams group by stud_id;
select exam_date, avg(mark) from d8_exams group by exam_date;
---3
select stud_id||';'||upper(surname)||';'||name||';'||stipend||';'||city||';'||birthday||';'||univ_id||'.' from d8_student;
select substr(name,1,1)||'.'||upper(surname)||'; место жительства - '||upper(city)||'; родился - '||birthday||'.' from d8_student;
select substr(name,1,1)||'.'||upper(surname)||'; место жительства - '||lower(city)||'; родился: '||TO_CHAR(birthday,'dd-mon-yyyy')||'.' from d8_student;
select name||' '||surname||' родился в '||to_char(birthday,'yyyy') from d8_student;
select surname, name, stipend*100 from d8_student; 
select name||' '||surname||' родился в '||to_char(birthday,'yyyy') from d8_student where kurs in (1,2,4);
select 'Код-'||univ_id||'; '||univ_name||'-г.' ||city||'; Рейтинг='||rating||'.' from d8_university;
select 'Код-'||univ_id||'; '||univ_name||'-г.' ||city||'; Рейтинг='||round(rating,-length(rating)+1)||'.' from d8_university;
--5
select stud_id, surname, stipend*1.2 as New_stipend from d8_student order by New_stipend;
select stud_id, surname, stipend*1.2 as New_stipend from d8_student order by surname;
select stud_id, max(mark) as MAX_mark from d8_exams group by stud_id order by stud_id;
select stud_id, min(mark) as MIN_mark from d8_exams group by stud_id order by stud_id;
select hour, subj_name, subj_id from d8_subject order by hour;
select hour, subj_name, subj_id from d8_subject order by hour DESC;
select sum(mark) as total_mark from d8_exams group by exam_date order by total_mark desc;
select avg(mark) as avg_mark, min(mark) as min_mark, max(mark) as max_mark from d8_exams group by exam_date order by avg(mark) desc, min(mark) desc, max(mark) desc;
---6
select * from d8_student where stipend < (select max(stipend) from d8_student) order by surname;
select * from d8_student where stipend > (select avg(stipend) from d8_student);
select * from d8_student where city = 'ВОРОНЕЖ' order by univ_id, kurs;
select * from d8_subject where hour = (select max(hour) from d8_subject);
select name, surname from d8_student s, d8_university u where s.city<>u.city;
select * from d8_university where city='МОСКВА' and rating <(select rating from d8_university where univ_name='ВОРОНЕЖСКИЙ_ГОСУДАРСТВЕННЫЙ_УНИВЕРСИТЕТ');
