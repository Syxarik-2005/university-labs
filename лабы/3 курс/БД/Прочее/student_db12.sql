-- Нужно написать триггер, который следит за таблицей. 
-- Когда кто-то добавляет или меняет лектора для курса, триггер должен проверить,
-- не слишком ли сильно номер лектора «отклоняется» от какого-то правила (номера курса) . 
-- Если отклонение слишком большое — выдать сообщение и записать это в отдельную таблицу-журнал.
-- Мы считаем, что ID лектора и ID предмета не должны отличаться друг от друга больше, чем на 30 (это наш порог)
CREATE TABLE D8_TRIGGER_LOG (
    log_id NUMBER GENERATED ALWAYS AS IDENTITY, -- Авто-номер записи
    event_date DATE DEFAULT SYSDATE,            -- Когда произошло
    action_type VARCHAR2(20),                   -- Что делали (INSERT или UPDATE)
    subj_id NUMBER,                             -- ID предмета
    lecturer_id NUMBER,                         -- ID лектора
    warning_msg VARCHAR2(255)                   -- Сообщение о нарушении
);

CREATE OR REPLACE TRIGGER trg_lecturer_bounds
BEFORE INSERT OR UPDATE ON D8_SUBJ_LECT
FOR EACH ROW 
DECLARE
    v_threshold CONSTANT NUMBER := 30; 
    v_deviation NUMBER;                
    v_action_str VARCHAR2(20); -- Переменная для хранения типа действия
BEGIN
    -- Вычисляем отклонение
    v_deviation := ABS(:NEW.SUBJ_ID - :NEW.LECTURER_ID);

    -- Сначала определяем тип действия в переменную PL/SQL!
    IF INSERTING THEN
        v_action_str := 'INSERT';
    ELSE
        v_action_str := 'UPDATE';
    END IF;

    -- Если порог превышен:
    IF v_deviation > v_threshold THEN
        
        DBMS_OUTPUT.PUT_LINE('? ВНИМАНИЕ! Сработал триггер!');
        DBMS_OUTPUT.PUT_LINE('Порог превышен! Факт: ' || v_deviation);
        DBMS_OUTPUT.PUT_LINE('Попытка назначить Лектора ID=' || :NEW.LECTURER_ID || ' на Предмет ID=' || :NEW.SUBJ_ID);

        INSERT INTO D8_TRIGGER_LOG (action_type, subj_id, lecturer_id, warning_msg)
        VALUES (
            v_action_str, 
            :NEW.SUBJ_ID,
            :NEW.LECTURER_ID,
            'Аномальное отклонение номеров: ' || v_deviation
        );
        
    END IF;
END;
/

SET SERVEROUTPUT ON;

BEGIN
    -- ТЕСТ 1: "Хорошая" запись. Разница 5.
    INSERT INTO D8_SUBJ_LECT (SUBJ_ID, LECTURER_ID) VALUES (10, 15);
    DBMS_OUTPUT.PUT_LINE('Тест 1 завершен (Триггер должен промолчать).');

    DBMS_OUTPUT.PUT_LINE('-----------------------------');

    -- ТЕСТ 2: "Плохая" запись. Разница 59.
    INSERT INTO D8_SUBJ_LECT (SUBJ_ID, LECTURER_ID) VALUES (60, 1);
    DBMS_OUTPUT.PUT_LINE('Тест 2 завершен (Триггер должен был сработать!).');
    
    COMMIT; -- Сохраняем изменения
END;
/

SELECT * FROM D8_TRIGGER_LOG;