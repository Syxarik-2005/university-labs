#include <iostream>
#include <cmath>
#include <iomanip>
#include <functional>
#include <chrono>

using namespace std;
using namespace std::chrono;

// Глобальная переменная для подсчета вызовов функции
int func_call_count = 0;

// === 1. ХОРОШАЯ ФУНКЦИЯ ===
// Корень примерно x = 1.521
double normal_function(double x) {
    func_call_count++;
    return pow(x, 3) - x - 2;
}

// === 2. ПЛОХАЯ ФУНКЦИЯ (С особенностью) ===
// f(x) = 1 / (x - 2). Разрыв в точке x = 2.
double bad_function(double x) {
    func_call_count++;
    return 1.0 / (x - 2.0);
}

// ==========================================
// МЕТОД ПОЛОВИННОГО ДЕЛЕНИЯ (ДИХОТОМИИ)
// ==========================================
void bisection_method(function<double(double)> f, double a, double b, double epsilon) {
    cout << "\n--- Метод половинного деления (Дихотомии) ---\n";
    func_call_count = 0;
    auto start_time = high_resolution_clock::now();

    double fa = f(a);
    double fb = f(b);

    if (fa * fb >= 0) {
        cout << "Ошибка: f(a) и f(b) должны быть разных знаков!\n";
        return;
    }

    double c;
    int iter = 0;
    cout << setw(5) << "Итер" << setw(12) << "a" << setw(12) << "b" << setw(12) << "x (корень)" << setw(15) << "f(x)" << "\n";

    while ((b - a) >= 2 * epsilon && iter < 100) {
        c = (a + b) / 2.0;
        double fc = f(c);
        iter++;

        // ПРЕДОХРАНИТЕЛЬ ОТ РАЗРЫВОВ ФУНКЦИИ
        if (abs(fc) > 10000.0) {
            cout << setw(5) << iter << setw(12) << fixed << setprecision(5) << a
                << setw(12) << b << setw(12) << c << setw(15) << "INFINITY!" << "\n";
            cout << "\n[!] АВАРИЙНАЯ ОСТАНОВКА: Значение функции уходит в бесконечность.\n";
            cout << "[!] Алгоритм нащупал вертикальную асимптоту вместо корня.\n";
            break;
        }

        cout << setw(5) << iter << setw(12) << fixed << setprecision(5) << a
            << setw(12) << b << setw(12) << c << setw(15) << fc << "\n";

        if (abs(fc) < epsilon) break;

        if (fa * fc < 0) {
            b = c;
            fb = fc;
        }
        else {
            a = c;
            fa = fc;
        }
    }

    auto end_time = high_resolution_clock::now();
    auto duration = duration_cast<microseconds>(end_time - start_time).count();

    cout << "\n>> СТАТИСТИКА: <<\n";
    cout << "Последний x: " << c << " ( f(x) = " << f(c) << " )\n";
    cout << "1) Количество итераций: " << iter << "\n";
    cout << "2) Вычислений функции:  " << func_call_count << "\n";
    cout << "3) Время работы:        " << duration << " микросекунд\n";
}

// ==========================================
// МЕТОД ХОРД
// ==========================================
void secant_method(function<double(double)> f, double a, double b, double epsilon) {
    cout << "\n--- Метод хорд ---\n";
    func_call_count = 0;
    auto start_time = high_resolution_clock::now();

    double fa = f(a);
    double fb = f(b);

    if (fa * fb >= 0) {
        cout << "Ошибка: f(a) и f(b) должны быть разных знаков!\n";
        return;
    }

    double c = a;
    double c_prev = a;
    int iter = 0;
    cout << setw(5) << "Итер" << setw(12) << "a" << setw(12) << "b" << setw(12) << "x (корень)" << setw(15) << "f(x)" << "\n";

    while (iter < 100) {
        c_prev = c;
        // Формула хорд
        c = a - (fa * (b - a)) / (fb - fa);
        double fc = f(c);
        iter++;

        // ПРЕДОХРАНИТЕЛЬ ОТ РАЗРЫВОВ ФУНКЦИИ
        if (abs(fc) > 10000.0) {
            cout << setw(5) << iter << setw(12) << fixed << setprecision(5) << a
                << setw(12) << b << setw(12) << c << setw(15) << "INFINITY!" << "\n";
            cout << "\n[!] АВАРИЙНАЯ ОСТАНОВКА: Произошло деление на ноль или скачок.\n";
            cout << "[!] Алгоритм нащупал вертикальную асимптоту вместо корня.\n";
            break;
        }

        cout << setw(5) << iter << setw(12) << fixed << setprecision(5) << a
            << setw(12) << b << setw(12) << c << setw(15) << fc << "\n";

        if (abs(c - c_prev) < epsilon || abs(fc) < epsilon) break;

        if (fa * fc < 0) {
            b = c;
            fb = fc;
        }
        else {
            a = c;
            fa = fc;
        }
    }

    auto end_time = high_resolution_clock::now();
    auto duration = duration_cast<microseconds>(end_time - start_time).count();

    cout << "\n>> СТАТИСТИКА: <<\n";
    cout << "Последний x: " << c << " ( f(x) = " << f(c) << " )\n";
    cout << "1) Количество итераций: " << iter << "\n";
    cout << "2) Вычислений функции:  " << func_call_count << "\n";
    cout << "3) Время работы:        " << duration << " микросекунд\n";
}

int main() {
    setlocale(LC_ALL, "Russian");
    double epsilon = 0.001;

    cout << "========================================================\n";
    cout << " ТЕСТ 1: Нормальная функция f(x) = x^3 - x - 2 на [1, 2]\n";
    cout << "========================================================\n";
    bisection_method(normal_function, 1.0, 2.0, epsilon);
    secant_method(normal_function, 1.0, 2.0, epsilon);

    cout << "\n\n========================================================\n";
    cout << " ТЕСТ 2: Плохая функция f(x) = 1 / (x - 2) на [1.1, 3.2]\n";
    cout << "         (Особенность - разрыв в x = 2)\n";
    cout << "========================================================\n";

    bisection_method(bad_function, 1.1, 3.2, epsilon);
    secant_method(bad_function, 1.1, 3.2, epsilon);

    cout << "\nВЫВОД ПО ТЕСТУ 2 (Для преподавателя):\n";
    cout << "Оба алгоритма сошлись к точке x = 2.0.\n";
    cout << "Однако значение функции f(x) в этой точке ушло в бесконечность.\n";
    cout << "Это доказывает, что алгоритмы нашли не корень, а точку разрыва (асимптоту)!\n";
    cout << "Алгоритмы обмануты, так как было нарушено базовое условие непрерывности.\n";

    return 0;
}