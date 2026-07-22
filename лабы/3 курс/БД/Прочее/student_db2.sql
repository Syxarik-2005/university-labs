--Задание 6. Использование явного курсора для перебора студентов из Москвы, использование цикла с %NOTFOUND и создание пользовательского исключения (стипендия < 600).
SET SERVEROUTPUT ON
DECLARE
    CURSOR mos_students_cur IS
        SELECT SURNAME, NAME, STIPEND
        FROM D8_STUDENT
        WHERE CITY = 'МОСКВА';
        
    v_surname D8_STUDENT.SURNAME%TYPE;
    v_name    D8_STUDENT.NAME%TYPE;
    v_stipend D8_STUDENT.STIPEND%TYPE;
    
    low_stipend_exception EXCEPTION;
    v_high_stipend CONSTANT NUMBER := 600;

BEGIN
    OPEN mos_students_cur;
    LOOP
        FETCH mos_students_cur INTO v_surname, v_name, v_stipend;
        EXIT WHEN mos_students_cur%NOTFOUND;
        
        -- Начало ВЛОЖЕННОГО блока для конкретного студента
        BEGIN 
            IF v_stipend < v_high_stipend THEN
                RAISE low_stipend_exception; -- Выбрасываем ошибку
            END IF;
            
            -- Этот код выполнится только если ошибки НЕ БЫЛО (стипендия >= 600)
            DBMS_OUTPUT.PUT_LINE('Студент: ' || v_surname || ' ' || v_name || ', Стипендия: ' || v_stipend);
            
        EXCEPTION
            -- Ловим ошибку ТУТ ЖЕ, цикл при этом НЕ прерывается и пойдет дальше
            WHEN low_stipend_exception THEN
                DBMS_OUTPUT.PUT_LINE('ИСКЛЮЧЕНИЕ: У студента ' || v_surname || ' стипендия ниже повышенной (' || v_stipend || ')!');
        END; 
        -- Конец вложенного блока
        
    END LOOP;
    CLOSE mos_students_cur;

EXCEPTION
    -- Глобальный перехват любых непредвиденных системных ошибок базы данных
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Критическая ошибка: ' || SQLERRM);
        IF mos_students_cur%ISOPEN THEN
            CLOSE mos_students_cur;
        END IF;
END;
/