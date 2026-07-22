-- 1. Создаем саму таблицу SUBJ_LEC
CREATE TABLE SUBJ_LEC (
    record_id NUMBER PRIMARY KEY, -- Это поле будем заполнять автоматически
    subject_id NUMBER,
    lecturer_id NUMBER
);

-- 2. Создаем ПОСЛЕДОВАТЕЛЬНОСТЬ
CREATE SEQUENCE sq_subj_lec
START WITH 1       -- Начать с цифры 1
INCREMENT BY 1;    -- Увеличивать на 1 с каждым шагом

-- 3. Заполняем таблицу, используя последовательность (.NEXTVAL)
INSERT INTO SUBJ_LEC (record_id, subject_id, lecturer_id) 
VALUES (sq_subj_lec.NEXTVAL, 10, 15);

INSERT INTO SUBJ_LEC (record_id, subject_id, lecturer_id) 
VALUES (sq_subj_lec.NEXTVAL, 20, 25);

INSERT INTO SUBJ_LEC (record_id, subject_id, lecturer_id) 
VALUES (sq_subj_lec.NEXTVAL, 30, 35);

COMMIT;

-- 4. Проверяем результат
SELECT * FROM SUBJ_LEC;



-- Чтобы прочитать чужую таблицу, нужно перед её названием написать имя владельца с точкой
SELECT UNIV_ID 
FROM friend_user.UNIVERCITY;






























-- 6. Создаем таблицу EXAM_MARKS
CREATE TABLE EXAM_MARKS (
    mark_id NUMBER PRIMARY KEY,
    student_id NUMBER,
    subject_id NUMBER,
    mark NUMBER,
    univ_id NUMBER
);

-- 7. Создаем ПОСЛЕДОВАТЕЛЬНОСТЬ для EXAM_MARKS
CREATE SEQUENCE sq_exam_marks
START WITH 1
INCREMENT BY 1;

-- 8. Заполняем таблицу, используя последовательность (.NEXTVAL)
INSERT INTO EXAM_MARKS (mark_id, student_id, subject_id, mark, univ_id)
VALUES (sq_exam_marks.NEXTVAL, 101, 1001, 5, 999);

INSERT INTO EXAM_MARKS (mark_id, student_id, subject_id, mark, univ_id)
VALUES (sq_exam_marks.NEXTVAL, 102, 1002, 4, 888);

INSERT INTO EXAM_MARKS (mark_id, student_id, subject_id, mark, univ_id)
VALUES (sq_exam_marks.NEXTVAL, 103, 1003, 5, 999);

COMMIT;

-- 9. Проверяем результат
SELECT * FROM EXAM_MARKS;

-- 10. Читаем первичный ключ из чужой таблицы (другого пользователя)
SELECT UNIV_ID
FROM friend_user.UNIVERSITY;