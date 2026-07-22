-- Создать пакет. Функция ищет кол-во предметов. Процедура без параметров записывает результаты поиска функции в таблицу.

-- Таблица для записи логов работы нашего пакета
CREATE TABLE D8_LOG_SUBJECT_CALLS (
    id             NUMBER GENERATED ALWAYS AS IDENTITY, -- Автоматический ID
    call_count     NUMBER, -- Количество обращений
    semester_num   NUMBER, -- Номер семестра
    hours_count    NUMBER, -- Количество часов
    subjects_count NUMBER, -- Найденное количество предметов
    log_date       DATE DEFAULT SYSDATE -- Дата записи (автоматически текущая)
);

-- Спецификация пакета (интерфейс)
CREATE OR REPLACE PACKAGE subject_manager_pkg IS
    FUNCTION get_subjects_count(p_semester NUMBER, p_hours NUMBER) RETURN NUMBER;
    PROCEDURE log_last_call;
END subject_manager_pkg;
/

--  Тело пакета (реализация)
CREATE OR REPLACE PACKAGE BODY subject_manager_pkg IS

    -- СКРЫТЫЕ ПЕРЕМЕННЫЕ ПАКЕТА (State)
    -- Они видны только внутри пакета. Они помнят значения между вызовами функций
    g_call_count      NUMBER := 0;  -- Счетчик вызовов (изначально 0)
    g_last_semester   NUMBER; -- Память для последнего семестра     
    g_last_hours      NUMBER; -- Память для последних часов     
    g_last_subj_count NUMBER; -- Память для последнего результата функции     

    -- 1. Реализация функции
    FUNCTION get_subjects_count(p_semester NUMBER, p_hours NUMBER) RETURN NUMBER IS
        v_result NUMBER;
    BEGIN
        -- Делаем запрос к таблице SUBJECT
        SELECT COUNT(*) 
        INTO v_result
        FROM D8_SUBJECT 
        WHERE SEMESTR = p_semester AND HOUR = p_hours;
        
        -- Увеличиваем счетчик обращений к функции на 1
        g_call_count := g_call_count + 1;
        
        -- ЗАПОМИНАЕМ параметры этого вызова в переменные пакета, 
        -- чтобы процедура потом смогла их забрать
        g_last_semester   := p_semester;
        g_last_hours      := p_hours;
        g_last_subj_count := v_result;
        -- Возвращаем результат
        RETURN v_result;
    END get_subjects_count;

    -- 2. Реализация процедуры
    PROCEDURE log_last_call IS
    BEGIN
    -- Процедуре не нужны параметры, она берет всё из переменных 'g_...'
        INSERT INTO D8_LOG_SUBJECT_CALLS (call_count, semester_num, hours_count, subjects_count)
        VALUES (g_call_count, g_last_semester, g_last_hours, g_last_subj_count);
        
        COMMIT;  -- Фиксируем изменения в базе
        
        DBMS_OUTPUT.PUT_LINE('Лог записан! Вызов номер: ' || g_call_count);
    END log_last_call;

END subject_manager_pkg;
/



-- Тестирование
SET SERVEROUTPUT ON;
DECLARE
    v_found NUMBER;
BEGIN
    -- 1. Вызываем функцию точно есть 1 семестр и 48 часов (Мат. Анализ, Алгебра)
    v_found := subject_manager_pkg.get_subjects_count(1, 48);
    DBMS_OUTPUT.PUT_LINE('Поиск 1 (1 сем, 48 ч). Найдено: ' || v_found);
    subject_manager_pkg.log_last_call;-- Вызываем процедуру (она запишет лог)
    
    DBMS_OUTPUT.PUT_LINE('------------------');
    
    -- 2. Делаем второй поиск есть 6 семестр и 32 часа (Численные методы и т.д.)
    v_found := subject_manager_pkg.get_subjects_count(6, 32);
    DBMS_OUTPUT.PUT_LINE('Поиск 2 (6 сем, 32 ч). Найдено: ' || v_found);
    subject_manager_pkg.log_last_call; -- Снова вызываем процедуру
END;
/











SELECT * FROM D8_LOG_SUBJECT_CALLS;

SELECT 
    id AS "№ Записи",
    call_count AS "Вызов функции №",
    semester_num AS "Семестр",
    hours_count AS "Часы",
    subjects_count AS "Найдено предметов",
    TO_CHAR(log_date, 'DD.MM.YYYY HH24:MI:SS') AS "Время записи"
FROM D8_LOG_SUBJECT_CALLS
ORDER BY id DESC;