#include <iostream>
#include <cmath>
#include <iomanip>

using namespace std;

void printTNH(string prefix, double a, double alpha, double beta) {
    cout << prefix << " <" << a << ", " << alpha << ", " << beta << ">\n";
}

void printTNI(string prefix, double a, double b, double alpha, double beta) {
    cout << prefix << " <" << a << ", " << b << ", " << alpha << ", " << beta << ">\n";
}

int main() {
    setlocale(LC_ALL, "rus");
    cout << fixed << setprecision(3); 

    cout << "=== Арифметика нечетких чисел ===\n"; // страница 57
    cout << "1. ТНЧ (Треугольные числа) <a, alpha, beta>\n";
    cout << "2. ТНИ (Трапециевидные интервалы) <a, b, alpha, beta>\n";
    cout << "Выберите тип (1 или 2): ";

    int choice;
    cin >> choice;

    if (choice == 1) {
        double a1, al1, be1, a2, al2, be2;
        cout << "\nВведите параметры ТНЧ A (a alpha beta): ";
        cin >> a1 >> al1 >> be1;
        cout << "Введите параметры ТНЧ B (a alpha beta): ";
        cin >> a2 >> al2 >> be2;

        // 1. Сложение
        double s_a = a1 + a2, s_al = al1 + al2, s_be = be1 + be2;

        // 2. Вычитание
        double v_a = a1 - a2, v_al = al1 + be2, v_be = be1 + al2;

        // 3. Умножение (с учетом знаков)
        double u_a, u_al, u_be;
        if (a1 > 0 && a2 > 0) {
            u_a = a1 * a2; u_al = a1 * al2 + a2 * al1; u_be = a1 * be2 + a2 * be1;
        }
        else if (a1 < 0 && a2 > 0) {
            u_a = a1 * a2; u_al = a2 * al1 - a1 * be2; u_be = a2 * be1 - a1 * al2;
        }
        else if (a1 < 0 && a2 < 0) {
            u_a = a1 * a2; u_al = -a2 * be1 - a1 * be2; u_be = -a2 * al1 - a1 * al2;
        }
        else if (a1 > 0 && a2 < 0) {
            // почему-то не было в методичке
            u_a = a1 * a2; u_al = a1 * be2 - a2 * al1; u_be = a1 * al2 - a2 * be1;
        }

        // 4. Деление
        double d_a = 0, d_al = 0, d_be = 0;
        if (a2 != 0) {
            d_a = a1 / a2;
            d_al = (a1 * be2 + a2 * al1) / (a2 * a2);
            d_be = (a1 * al2 + a2 * be1) / (a2 * a2);
        }

        // 5. Обратное число
        double inv_a = 0, inv_al = 0, inv_be = 0;
        if (a1 > 0) {
            inv_a = 1.0 / a1;
            inv_al = be1 / (a1 * a1);
            inv_be = al1 / (a1 * a1);
        }

        cout << "\n--- Результаты (ТНЧ) ---\n";
        printTNH("A + B \t=", s_a, s_al, s_be);
        printTNH("A - B \t=", v_a, v_al, v_be);
        printTNH("A * B \t=", u_a, u_al, u_be);
        if (a2 != 0) printTNH("A / B \t=", d_a, d_al, d_be);
        if (a1 > 0)  printTNH("A^-1 \t=", inv_a, inv_al, inv_be);

    }
    else if (choice == 2) {
        double a1, b1, al1, be1, a2, b2, al2, be2;
        cout << "\nВведите параметры ТНИ A (a b alpha beta): ";
        cin >> a1 >> b1 >> al1 >> be1;
        cout << "Введите параметры ТНИ B (a b alpha beta): ";
        cin >> a2 >> b2 >> al2 >> be2;

        // 1. Сложение
        double s_a = a1 + a2, s_b = b1 + b2, s_al = al1 + al2, s_be = be1 + be2;

        // 2. Вычитание
        double v_a = a1 - b2, v_b = b1 - a2, v_al = al1 + be2, v_be = be1 + al2;

        // 3. Умножение
        double u_a = 0, u_b = 0, u_al = 0, u_be = 0;
        if (a1 >= 0 && a2 >= 0) {
            u_a = a1 * a2; u_b = b1 * b2;
            u_al = a1 * al2 + a2 * al1; u_be = b1 * be2 + b2 * be1;
        }
        else {
            cout << "\nУмножение посчитано не будет: для ТНИ с отрицательными числами нужны другие формулы!\n";
        }

        // 4. Деление
        double d_a = 0, d_b = 0, d_al = 0, d_be = 0;
        if (a2 != 0 && b2 != 0) {
            d_a = a1 / b2; d_b = b1 / a2;
            d_al = (a1 * be2 + b2 * al1) / (b2 * b2);
            d_be = (b1 * al2 + a2 * be1) / (a2 * a2);
        }

        // 5. Обратное
        double inv_a = 0, inv_b = 0, inv_al = 0, inv_be = 0;
        if (a1 > 0) {
            inv_a = 1.0 / b1; inv_b = 1.0 / a1;
            inv_al = be1 / (b1 * b1); inv_be = al1 / (a1 * a1);
        }

        cout << "\n--- Результаты (ТНИ) ---\n";
        printTNI("A + B \t=", s_a, s_b, s_al, s_be);
        printTNI("A - B \t=", v_a, v_b, v_al, v_be);
        if (a1 >= 0 && a2 >= 0) printTNI("A * B \t=", u_a, u_b, u_al, u_be);
        if (a2 != 0 && b2 != 0) printTNI("A / B \t=", d_a, d_b, d_al, d_be);
        if (a1 > 0)  printTNI("A^-1 \t=", inv_a, inv_b, inv_al, inv_be);
    }
    else {
        cout << "Ошибка: неверный выбор\n";
    }

}