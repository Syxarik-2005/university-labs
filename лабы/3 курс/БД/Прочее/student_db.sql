--7
select * from d8_student s where s.city=(select city from d8_university u where s.univ_id=u.univ_id);
select * from d8_student s where s.city<>(select city from d8_university u where s.univ_id=u.univ_id) order by s.univ_id, s.kurs;
select * from d8_lecturer l where l.city<>(select city from d8_university u where l.univ_id=u.univ_id)order by l.univ_id;
select * from d8_subject s1 where s1.hour = (select max(s2.hour) from d8_subject s2 where s1.semestr=s1.semestr) order by s1.semestr;
select * from d8_student s1 where s1.stipend>(select avg(s2.stipend) from d8_student s2 where s1.kurs=s2.kurs);
select * from d8_student s1 where s1.stipend=(select min(s2.stipend) from d8_student s2 where s1.univ_id=s2.univ_id) order by s1.univ_id, s1.stipend;
select * from d8_university u where (select count(*) from d8_student s where u.univ_id=s.univ_id)>10 order by u.rating;
select * from d8_university u where (select count(*) from d8_lecturer l where u.univ_id=l.univ_id)>5 order by u.rating;
--8
select * from d8_exams e where e.stud_id in (select s.stud_id from d8_student s where s.surname='ÑÎÊÎËÎÂ');
select name from d8_student where stud_id in (select stud_id from d8_exams where subj_id=2 and mark> (select avg(mark) from d8_exams));
select name from d8_student where stud_id in (select stud_id from d8_exams where subj_id=1 and mark < (select avg(mark) from d8_exams));
select stud_id, count(distinct subj_id) as subj_count from d8_exams group by stud_id having count(distinct subj_id) > 4;
select * from d8_student s1 where s1.stipend = (select max(s2.stipend) from d8_student s2 where s1.city=s2.city);
select * from d8_student s1 where s1.city not in (select city from d8_university u);
select name, stud_id from d8_student s1 where city <> (select city from d8_university u where s1.univ_id = u.univ_id);
select * from d8_student s join d8_university u on s.univ_id=u.univ_id where s.city<>u.city;
--9
select * from d8_student s where exists (select 1 from d8_university u where s.univ_id=u.univ_id and u.rating>300);
select * from d8_student s join d8_university u on s.univ_id=u.univ_id where u.rating>300;
select * from d8_student s where exists (select 1 from d8_university u where s.univ_id<>u.univ_id and s.city=u.city);
select * from d8_subject s where exists (select 1 from d8_exams e where s.subj_id=e.subj_id and e.mark>3);
select distinct(s.city) from d8_student s where exists (select 1 from d8_university u where s.city=u.city);
select distinct(s.city) from d8_student s where not exists (select 1 from d8_university u where s.city=u.city);
select distinct(s.subj_name) from d8_subject s where not exists (select 1 from d8_subj_lect l where l.subj_id=s.subj_id);
select distinct(s1.subj_name) from d8_subject s1 group by subj_name having count(s1.semestr)>1;
--10
select s1.subj_name from d8_subject s1 where subj_id in (select s2.subj_id from d8_subject s2 group by s2.subj_id having count(s2.semestr)>0);
select name, surname from d8_student s where s.stud_id in (select stud_id from d8_exams e where mark in (3,4,5) group by e.stud_id having count (distinct mark)=3);
select stud_id from d8_exams e1 where mark = any (select mark from d8_exams e2 where e2.stud_id=12) and e1.stud_id!=12;
select count(*) as without_marks from d8_student s1 where not exists (select 1 from d8_exams e2 where s1.stud_id=e2.stud_id);
--select distinct s.subj_id, s.subj_name from d8_subject s join d8_subj_lect sl on s.subj_id=sl.subj_id join d8_lecturer l on sl.lecturer_id=l.lecturer_id where l.surname='ÑÈÄÎÐÎÂ';
SELECT subj_id, subj_name FROM d8_subject WHERE subj_id IN (SELECT subj_id FROM d8_subj_lect WHERE lecturer_id = (SELECT lecturer_id FROM d8_lecturer WHERE surname = 'ÑÈÄÎÐÎÂ'));
select l.name, l.surname from d8_lecturer l where l.lecturer_id in (select l.lecturer_id from d8_subj_lect sl where subj_id in (select subj_id from d8_subject s where semestr=1));
--select l.name, l.surname from d8_lecturer l where exists (select 1 from d8_subj_lect sl where sl.lecturer_id=l.lecturer_id and sl.subj_id in (select subj_id from d8_subj_lect sl2 where sl2.lecturer_id=(select lecturer_id from d8_lecturer where surname='ÑÈÄÎÐÎÂ'))) and l.surname!='ÑÈÄÎÐÎÂ';
SELECT DISTINCT name, surname FROM d8_lecturer WHERE lecturer_id IN (SELECT lecturer_id FROM d8_subj_lect WHERE subj_id IN (SELECT subj_id FROM d8_subj_lect WHERE lecturer_id = (SELECT lecturer_id FROM d8_lecturer WHERE surname = 'Ñîðîêèí')))AND surname != 'Ñîðîêèí';
select * from d8_student s where s.univ_id in (select univ_id from d8_university u where u.city = (select min(city) from d8_university));