-- переключаемся в наш контейнер
ALTER SESSION SET CONTAINER = XEPDB1;

-- 1. Создаем "другого пользователя"
CREATE USER friend_user IDENTIFIED BY 12345;
GRANT CONNECT, RESOURCE TO friend_user;
ALTER USER friend_user QUOTA UNLIMITED ON users;

-- 2. Создаем у него таблицу 
CREATE TABLE friend_user.UNIVERCITY (
    UNIV_ID NUMBER PRIMARY KEY, -- этот первичный ключ нам и надо будет прочитать
    UNIV_NAME VARCHAR2(50)
);

-- 3. добавим туда пару строк
INSERT INTO friend_user.UNIVERCITY VALUES (999, 'МГУ');
INSERT INTO friend_user.UNIVERCITY VALUES (888, 'ВГУ');
COMMIT;

-- 4. САМОЕ ГЛАВНОЕ: Другой пользователь дает право нашему студенту читать его таблицу
GRANT SELECT ON friend_user.UNIVERCITY TO student;



















































-- =============================================
-- ЗАДАНИЕ 5: Таблица EXAM_MARKS
-- =============================================

-- 1. Переключаемся в наш контейнер
ALTER SESSION SET CONTAINER = XEPDB1;

-- 2. Создаем "другого пользователя" (если еще не создан)
CREATE USER friend_user IDENTIFIED BY 12345;
GRANT CONNECT, RESOURCE TO friend_user;
ALTER USER friend_user QUOTA UNLIMITED ON USERS;

-- 3. Создаем у него таблицу UNIVERSITY
CREATE TABLE friend_user.UNIVERSITY (
    UNIV_ID NUMBER PRIMARY KEY,
    UNIV_NAME VARCHAR2(50)
);

-- 4. Добавляем пару строк
INSERT INTO friend_user.UNIVERSITY VALUES (999, 'MTY');
INSERT INTO friend_user.UNIVERSITY VALUES (888, 'BTY');
COMMIT;

-- 5. Другой пользователь дает право нашему студенту читать его таблицу
GRANT SELECT ON friend_user.UNIVERSITY TO student;








