#include <iostream>
#include <cmath>
#include <iomanip>
#include <functional>

using namespace std;

// === 1. ХОРОШАЯ ФУНКЦИЯ ===
// Корень примерно x = 1.521
double normal_function(double x) {
    return pow(x, 3) - x - 2;
}

// === 2. ПЛОХАЯ ФУНКЦИЯ (С особенностью) ===
// f(x) = 1 / (x - 2). Разрыв в точке x = 2.
double bad_function(double x) {
    return 1.0 / (x - 2.0);
}

// ==========================================
// МЕТОД ПОЛОВИННОГО ДЕЛЕНИЯ (ДИХОТОМИИ)
// ==========================================
void bisection_method(function<double(double)> f, double a, double b, double epsilon) {
    cout << "\n--- Метод половинного деления ---\n";
    if (f(a) * f(b) >= 0) {
        cout << "Ошибка: f(a) и f(b) должны быть разных знаков!\n";
        return;
    }

    double c;
    int iter = 0;
    cout << setw(5) << "Итер" << setw(15) << "a" << setw(15) << "b" << setw(15) << "x (корень)" << setw(15) << "f(x)" << "\n";

    while ((b - a) >= 2 * epsilon && iter < 100) {
        c = (a + b) / 2.0; // Делим пополам
        iter++;

        cout << setw(5) << iter << setw(15) << fixed << setprecision(6) << a
            << setw(15) << b << setw(15) << c << setw(15) << f(c) << "\n";

        if (abs(f(c)) < epsilon) break; // Нашли точный корень

        if (f(a) * f(c) < 0) {
            b = c; // Корень в левой половине
        }
        else {
            a = c; // Корень в правой половине
        }
    }

    cout << ">> Результат дихотомии: x = " << c << " (f(x) = " << f(c) << ")\n";
}

// ==========================================
// МЕТОД ХОРД
// ==========================================
void secant_method(function<double(double)> f, double a, double b, double epsilon) {
    cout << "\n--- Метод хорд ---\n";
    if (f(a) * f(b) >= 0) {
        cout << "Ошибка: f(a) и f(b) должны быть разных знаков!\n";
        return;
    }

    double c = a;
    double c_prev = a;
    int iter = 0;
    cout << setw(5) << "Итер" << setw(15) << "a" << setw(15) << "b" << setw(15) << "x (корень)" << setw(15) << "f(x)" << "\n";

    while (iter < 100) {
        c_prev = c;
        // Формула пересечения хорды с осью X
        c = a - (f(a) * (b - a)) / (f(b) - f(a));
        iter++;

        cout << setw(5) << iter << setw(15) << fixed << setprecision(6) << a
            << setw(15) << b << setw(15) << c << setw(15) << f(c) << "\n";

        // Критерий остановки: изменение x меньше epsilon или f(x) близка к нулю
        if (abs(c - c_prev) < epsilon || abs(f(c)) < epsilon) break;

        if (f(a) * f(c) < 0) {
            b = c; // Обновляем правую границу
        }
        else {
            a = c; // Обновляем левую границу
        }
    }

    cout << ">> Результат метода хорд: x = " << c << " (f(x) = " << f(c) << ")\n";
}

int main() {
    setlocale(LC_ALL, "Russian");
    double epsilon = 0.001; // Точность

    cout << "========================================================\n";
    cout << " ТЕСТ 1: Нормальная функция f(x) = x^3 - x - 2 на [1, 2]\n";
    cout << "========================================================\n";
    bisection_method(normal_function, 1.0, 2.0, epsilon);
    secant_method(normal_function, 1.0, 2.0, epsilon);

    cout << "\n\n========================================================\n";
    cout << " ТЕСТ 2: Плохая функция f(x) = 1 / (x - 2) на [1.1, 3.2]\n";
    cout << "         (Особенность - разрыв 2-го рода в x = 2)\n";
    cout << "========================================================\n";

    // Мы берем несимметричный отрезок[1.1, 3.2], чтобы избежать 
    // случайного точного попадания ровно в 2.0 на первой же итерации (деления на ноль в программе).
    bisection_method(bad_function, 1.1, 3.2, epsilon);
    secant_method(bad_function, 1.1, 3.2, epsilon);

    cout << "\nВЫВОД ПО ТЕСТУ 2:\n";
    cout << "Оба алгоритма сошлись к точке x = 2.0.\n";
    cout << "Однако значение функции f(x) в этой точке огромно (или бесконечно),\n";
    cout << "что доказывает: алгоритмы нашли не корень, а точку разрыва (асимптоту)!\n";
    cout << "Алгоритмы обмануты, так как было нарушено условие непрерывности.\n";

    return 0;
}