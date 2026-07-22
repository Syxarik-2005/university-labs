CREATE OR REPLACE PACKAGE f1_manager_pkg IS
    -- 1. Функция: сколько раз пилот выступал на конкретной трассе
    FUNCTION get_pilot_races_on_track(p_pilot_id NUMBER, p_track_id NUMBER) RETURN NUMBER;

    -- 2. Функция: сколько раз пилот приезжал на подиум (Топ-3)
    FUNCTION get_pilot_podiums(p_pilot_id NUMBER) RETURN NUMBER;

    -- 3. Процедуры для таблицы PILOTS (Добавление и изменение)
    PROCEDURE add_pilot(p_pilot_id NUMBER, p_first_name VARCHAR2, p_last_name VARCHAR2, p_birth_date DATE, p_team_id NUMBER, p_country_id NUMBER);
    PROCEDURE update_pilot_team(p_pilot_id NUMBER, p_new_team_id NUMBER);

    -- 4. Процедуры для таблицы TEAMS (Добавление и изменение)
    PROCEDURE add_team(p_team_id NUMBER, p_team_name VARCHAR2, p_chief VARCHAR2, p_country_id NUMBER, p_profit NUMBER);
    PROCEDURE update_team_profit(p_team_id NUMBER, p_new_profit NUMBER);
END f1_manager_pkg;
/

CREATE OR REPLACE PACKAGE BODY f1_manager_pkg IS

    -- 1. Считаем выступления пилота на трассе
    FUNCTION get_pilot_races_on_track(p_pilot_id NUMBER, p_track_id NUMBER) RETURN NUMBER IS
        v_count NUMBER;
    BEGIN
        SELECT COUNT(*)
        INTO v_count
        FROM RESULTS r
        JOIN COMPETITIONS c ON r.COMPETITION_ID = c.COMPETITION_ID
        WHERE r.PILOT_ID = p_pilot_id 
          AND c.TRACK_ID = p_track_id;
          
        RETURN NVL(v_count, 0);
    END get_pilot_races_on_track;

    -- 2. Считаем подиумы пилота (1, 2 или 3 место)
    FUNCTION get_pilot_podiums(p_pilot_id NUMBER) RETURN NUMBER IS
        v_podiums NUMBER;
    BEGIN
        SELECT COUNT(*)
        INTO v_podiums
        FROM RESULTS
        WHERE PILOT_ID = p_pilot_id 
          AND POSITION IN (1, 2, 3);
          
        RETURN NVL(v_podiums, 0);
    END get_pilot_podiums;

    -- 3. Процедуры для ПИЛОТОВ
    PROCEDURE add_pilot(p_pilot_id NUMBER, p_first_name VARCHAR2, p_last_name VARCHAR2, p_birth_date DATE, p_team_id NUMBER, p_country_id NUMBER) IS
    BEGIN
        INSERT INTO PILOTS (PILOT_ID, FIRST_NAME, LAST_NAME, BIRTH_DATE, TEAM_ID, COUNTRY_ID) 
        VALUES (p_pilot_id, p_first_name, p_last_name, p_birth_date, p_team_id, p_country_id);
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Пилот добавлен: ' || p_first_name || ' ' || p_last_name);
    END add_pilot;

    PROCEDURE update_pilot_team(p_pilot_id NUMBER, p_new_team_id NUMBER) IS
    BEGIN
        UPDATE PILOTS 
        SET TEAM_ID = p_new_team_id
        WHERE PILOT_ID = p_pilot_id;
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Команда пилота (ID: ' || p_pilot_id || ') успешно обновлена.');
    END update_pilot_team;

    -- 4. Процедуры для КОМАНД
    PROCEDURE add_team(p_team_id NUMBER, p_team_name VARCHAR2, p_chief VARCHAR2, p_country_id NUMBER, p_profit NUMBER) IS
    BEGIN
        INSERT INTO TEAMS (TEAM_ID, TEAM_NAME, CHIEF, COUNTRY_ID, PROFIT) 
        VALUES (p_team_id, p_team_name, p_chief, p_country_id, p_profit);
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Команда добавлена: ' || p_team_name);
    END add_team;

    PROCEDURE update_team_profit(p_team_id NUMBER, p_new_profit NUMBER) IS
    BEGIN
        UPDATE TEAMS 
        SET PROFIT = p_new_profit
        WHERE TEAM_ID = p_team_id;
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Бюджет/Прибыль команды (ID: ' || p_team_id || ') обновлен.');
    END update_team_profit;

END f1_manager_pkg;
/





SET SERVEROUTPUT ON;
DECLARE
    v_races NUMBER;
    v_podiums NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('--- ТЕСТИРОВАНИЕ ПРОЦЕДУР ---');
    -- Добавляем команду и пилота
    f1_manager_pkg.add_team(999, 'Test Racing Team', 'John Doe', 1, 500000);
    f1_manager_pkg.add_pilot(999, 'Max', 'Speed', TO_DATE('01.01.1990', 'DD.MM.YYYY'), 999, 1);
    
    -- Меняем прибыль
    f1_manager_pkg.update_team_profit(999, 800000);
    
    DBMS_OUTPUT.PUT_LINE(CHR(10) || '--- ТЕСТИРОВАНИЕ ФУНКЦИЙ ---');
    -- Считаем статистику для пилота с ID 1
    v_races := f1_manager_pkg.get_pilot_races_on_track(1, 1);
    v_podiums := f1_manager_pkg.get_pilot_podiums(1);
    
    DBMS_OUTPUT.PUT_LINE('Выступлений пилота(ID=1) на трассе(ID=1): ' || v_races);
    DBMS_OUTPUT.PUT_LINE('Всего подиумов у пилота(ID=1): ' || v_podiums);

    -- УДАЛЯЕМ ЗА СОБОЙ МУСОР, чтобы скрипт можно было запускать много раз
    DELETE FROM PILOTS WHERE PILOT_ID = 999;
    DELETE FROM TEAMS WHERE TEAM_ID = 999;
    COMMIT;
END;
/