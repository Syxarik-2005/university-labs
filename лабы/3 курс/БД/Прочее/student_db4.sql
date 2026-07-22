-- 1. Создаем мини-таблицы для демонстрации каскадного обновления
CREATE TABLE DEMO_TEAMS (
    TEAM_ID NUMBER PRIMARY KEY,
    TEAM_NAME VARCHAR2(50)
);

CREATE TABLE DEMO_PILOTS (
    PILOT_ID NUMBER PRIMARY KEY,
    NAME VARCHAR2(50),
    TEAM_ID NUMBER,
    CONSTRAINT fk_demo_team FOREIGN KEY (TEAM_ID) REFERENCES DEMO_TEAMS(TEAM_ID)
);

-- 2. Вставляем тестовые данные (Команда 10, Пилот в 10-й команде)
INSERT INTO DEMO_TEAMS VALUES (10, 'Ferrari');
INSERT INTO DEMO_PILOTS VALUES (1, 'Leclerc', 10);
COMMIT;

-- 3. СОЗДАЕМ ТРИГГЕР (Эмуляция каскадного обновления)
CREATE OR REPLACE TRIGGER trg_demo_cascade
AFTER UPDATE OF TEAM_ID ON DEMO_TEAMS
FOR EACH ROW -- Триггер срабатывает для каждой измененной строки
BEGIN
    -- Автоматически обновляем ID команды у пилотов при изменении главной таблицы
    UPDATE DEMO_PILOTS
    SET TEAM_ID = :NEW.TEAM_ID
    WHERE TEAM_ID = :OLD.TEAM_ID;
    
    -- Выводим сообщение об успехе
    DBMS_OUTPUT.PUT_LINE('ТРИГГЕР СРАБОТАЛ: Каскадное обновление выполнено! ID изменен с ' || :OLD.TEAM_ID || ' на ' || :NEW.TEAM_ID);
END;
/

SELECT * FROM DEMO_PILOTS;

SET SERVEROUTPUT ON;

BEGIN
    DBMS_OUTPUT.PUT_LINE('Меняем ID команды Ferrari с 10 на 99 в таблице команд...');
    
    -- Мы обновляем ТОЛЬКО таблицу команд. 
    -- Пилоты должны обновиться сами благодаря триггеру.
    UPDATE DEMO_TEAMS SET TEAM_ID = 98 WHERE TEAM_ID = 10;
    COMMIT;
END;
/


-- Показываем, что у пилота ID команды тоже поменялся на 99!
SELECT * FROM DEMO_PILOTS;





























DROP TRIGGER trg_demo_cascade;
DROP TABLE DEMO_PILOTS;
DROP TABLE DEMO_TEAMS;


SET SERVEROUTPUT ON;

-- 1. Создаем демо-таблицы
CREATE TABLE DEMO_TEAMS (
    TEAM_ID NUMBER PRIMARY KEY,
    TEAM_NAME VARCHAR2(50)
);

CREATE TABLE DEMO_PILOTS (
    PILOT_ID NUMBER PRIMARY KEY,
    NAME VARCHAR2(50),
    TEAM_ID NUMBER,
    CONSTRAINT fk_demo_team FOREIGN KEY (TEAM_ID) REFERENCES DEMO_TEAMS(TEAM_ID)
);

-- 2. Вставляем данные
INSERT INTO DEMO_TEAMS VALUES (10, 'Ferrari');
INSERT INTO DEMO_PILOTS VALUES (1, 'Leclerc', 10);
COMMIT;

-- 3. Создаем триггер
CREATE OR REPLACE TRIGGER trg_demo_cascade
AFTER UPDATE OF TEAM_ID ON DEMO_TEAMS
FOR EACH ROW
BEGIN
    UPDATE DEMO_PILOTS SET TEAM_ID = :NEW.TEAM_ID WHERE TEAM_ID = :OLD.TEAM_ID;
    DBMS_OUTPUT.PUT_LINE('ТРИГГЕР СРАБОТАЛ: ID команды изменен с ' || :OLD.TEAM_ID || ' на ' || :NEW.TEAM_ID);
END;
/

-- 4. Проверяем работу
BEGIN
    DBMS_OUTPUT.PUT_LINE('Запуск теста обновления...');
    UPDATE DEMO_TEAMS SET TEAM_ID = 99 WHERE TEAM_ID = 10;
    COMMIT;
END;
/

-- 5. Смотрим результат
SELECT * FROM DEMO_PILOTS;





















