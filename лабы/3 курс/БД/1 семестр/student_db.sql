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
--7
select * from d8_student s where city = (select city from d8_university u where s.univ_id=u.univ_id);
select * from d8_student s where city <> (select city from d8_university u where s.univ_id=u.univ_id) order by s.univ_id, s.kurs;
select * from d8_lecturer l where city <> (select city from d8_university u where u.univ_id=l.lecturer_id) order by l.univ_id, l.city;
select * from d8_subject s1 where s1.hour = (select max(s1.hour) from d8_subject s2 where s2.semestr=s1.semestr) order by s1.semestr, s1.subj_name;
select s1.surname, s1.name, s1.kurs, s1.stipend from d8_student s1 where s1.stipend > (select avg(s2.stipend) from d8_student s2 where s2.kurs=s1.kurs) order by s1.kurs, s1.stipend desc;
select u.univ_name, avg(s.stipend) as avg_stipend from d8_student s join d8_university u on s.univ_id=u.univ_id group by u.univ_id, u.univ_name having avg(s.stipend) = (select DISTINCT avg(s.stipend) from d8_student) order by avg_stipend desc;
select s1.univ_id, s1.surname, s1.name, s1.stipend from d8_student s1 where (select count(*) from d8_student s2 where s2.univ_id = s1.univ_id) > 10 order by s1.univ_id, s1.stipend desc;
select u.univ_name, u.rating, count(l.lecturer_id) as lecturer_count from d8_university u join d8_lecturer l on u.univ_id=l.univ_id group by u.univ_id, u.univ_name, u.rating having count(l.lecturer_id) > 5 order by u.rating desc;
--8
--select stud_id, surname, name, birthday from d8_student where birthday < (select birthday from d8_student where stud_id=20);
select e.exam_date, (select s.subj_name from d8_subject s where s.subj_id = e.subj_id) as subject_name, MARK from d8_exams e where e.stud_id in (SELECT stud_id from d8_student where surname='СОКОЛОВ');
select s.surname, s.name from d8_student s where s.stud_id in (select stud_id from d8_exams where subj_id =1 and MARK > (select avg(mark) from d8_exams));
select s.surname, s.name from d8_student s where s.stud_id in (select stud_id from d8_exams where subj_id =1 and MARK < (select avg(mark) from d8_exams));
select (select s.surname||' '||s.name from d8_student s where s.stud_id=e.stud_id) as student_name, count(e.subj_id) as subject_count from d8_exams e group by e.stud_id having count(e.subj_id)>3 order by subject_count desc;
select s1.surname, s1.name, s1.stud_id, s1.stipend, s1.city from d8_student s1 where s1.stipend = (select max(s2.stipend) from d8_student s2 where s2.city=s1.city) order by s1.city;
select surname, name, stud_id, city from d8_student where city not in (select distinct city from d8_university);
select s.surname, s.name, s.stud_id from d8_student s where city <> (select u.city from d8_university u where u.univ_id =s.univ_id);
--9 
SELECT * FROM D8_STUDENT s WHERE EXISTS (SELECT 1 FROM D8_UNIVERSITY u WHERE u.UNIV_ID = s.UNIV_ID AND u.RATING > 300);
SELECT s.* FROM D8_STUDENT s JOIN D8_UNIVERSITY u ON s.UNIV_ID = u.UNIV_ID WHERE u.RATING > 300;
SELECT * FROM D8_STUDENT s WHERE EXISTS (SELECT 1 FROM D8_UNIVERSITY u WHERE u.CITY = s.CITY AND u.UNIV_ID <> s.UNIV_ID);
SELECT s.SUBJ_NAME FROM D8_SUBJECT s WHERE EXISTS (SELECT 1 FROM D8_EXAMS e WHERE e.SUBJ_ID = s.SUBJ_ID GROUP BY e.SUBJ_ID HAVING COUNT(DISTINCT e.STUD_ID) > 1);
SELECT DISTINCT s.CITY FROM D8_STUDENT s WHERE EXISTS (SELECT 1 FROM D8_UNIVERSITY u WHERE u.CITY = s.CITY);
SELECT DISTINCT s.CITY FROM D8_STUDENT s WHERE NOT EXISTS (SELECT 1 FROM D8_UNIVERSITY u WHERE u.CITY = s.CITY);
SELECT s.SUBJ_NAME FROM D8_SUBJECT s WHERE NOT EXISTS (SELECT 1 FROM D8_SUBJ_LECT sl WHERE sl.SUBJ_ID = s.SUBJ_ID);
SELECT SUBJ_NAME FROM D8_SUBJECT GROUP BY SUBJ_NAME HAVING COUNT(*) = 1;
