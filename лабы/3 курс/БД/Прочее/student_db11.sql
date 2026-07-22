/*
CREATE OR REPLACE FUNCTION get_sum_marks_in_range (
    p_min_student_id IN NUMBER, -- Параметр: начало интервала (от какого номера)
    p_max_student_id IN NUMBER  -- Параметр: конец интервала (до какого номера)
) RETURN NUMBER -- Указываем, что функция вернет число (сумму)
IS
    v_total_sum NUMBER; -- Локальная переменная для хранения результата
BEGIN
    -- Вычисляем сумму баллов и сразу записываем в переменную v_total_sum.
    -- Используем NVL, чтобы если студентов в таком интервале нет, вернулся 0, а не пустота (NULL).
    SELECT NVL(SUM(MARK), 0)
    INTO v_total_sum
    FROM D8_EXAMS -- Замени на D8_EXAM_MARKS, если нужно
    WHERE STUDENT_ID BETWEEN p_min_student_id AND p_max_student_id;

    -- Обязательное действие для функции - вернуть результат
    RETURN v_total_sum;
END get_sum_marks_in_range;
/

SET SERVEROUTPUT ON;

DECLARE
    v_result NUMBER; -- Переменная, куда мы положим ответ от функции
    
    -- Задаем наш интервал (для примера от 1 до 100)
    v_start_id NUMBER := 1;
    v_end_id   NUMBER := 100;
BEGIN
    -- Вызываем функцию, передаем ей наши переменные и сохраняем ответ
    v_result := get_sum_marks_in_range(v_start_id, v_end_id);
    
    -- Выводим красиво на экран
    DBMS_OUTPUT.PUT_LINE('Сумма баллов для студентов с номерами от ' || v_start_id || ' до ' || v_end_id || ' равна: ' || v_result);
END;
/*/















-- Функция вычисляет сумму баллов для студентов, ID которых находится в заданном диапазоне.
-- 1. Создаем функцию
CREATE OR REPLACE FUNCTION get_sum_marks_in_range (
    p_start_id IN NUMBER,
    p_end_id   IN NUMBER
) RETURN NUMBER IS
    v_total_sum NUMBER;
BEGIN
    SELECT SUM(MARK) INTO v_total_sum
    FROM D8_EXAMS
    WHERE STUD_ID BETWEEN p_start_id AND p_end_id;
    
    RETURN NVL(v_total_sum, 0); -- Если оценок нет, вернет 0 вместо NULL
END get_sum_marks_in_range;
/

-- 2. Как вызвать (пример для ID от 1 до 10):
SELECT get_sum_marks_in_range(1, 10) AS result_sum FROM DUAL;





















