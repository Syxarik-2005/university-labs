#include <iostream>
#include <algorithm>
#include <iomanip>
#include <cmath>
using namespace std;

void printLine(string name, double* values, int n) {
    cout << name << "\t| ";
    for (int i = 0; i < n; i++) {
        cout << fixed << setprecision(2) << values[i] << " ";
    }
    cout << endl;
}

int main()
{
    setlocale(LC_ALL, "rus");
    int n = 5;
    double x[] = { 10,20,30,40,50 };
    double A[] = { 1.0,0.8,0.4,0.1,0.0 };
    double B[] = { 0.0,0.2,0.9,0.9,0.2 };
    cout << "Операции над нечеткими множествами\n\n";
    cout << "X (Универсум):\t ";
    for (int i = 0; i < n; i++) cout << (int)x[i] << "   ";
    cout << "\n------------------------------------------\n";
    printLine("А (Множество)", A, n);
    printLine("B (Множество)", B, n);
    cout << "\n";

    cout << "1. Объединение (A U B):\n"; // Формула: max(A, B)
    cout << "Результат:\t| ";
    for (int i = 0; i < n; i++) {
        double res = max(A[i], B[i]);
        cout << res << " ";
    }
    cout << "\n\n";

    cout << "2. Пересечение (A n B):\n"; // Формула: min(A, B)
    cout << "Результат:\t| ";
    for (int i = 0; i < n; i++) {
        double res = min(A[i], B[i]);
        cout << res << " ";
    }
    cout << "\n\n";

    cout << "3. Дополнение (not A):\n"; // Формула: 1 - A
    cout << "Результат:\t| ";
    for (int i = 0; i < n; i++) {
        double res = 1.0 - A[i];
        cout << res << " ";
    }
    cout << "\n\n";

    cout << "4. Разность (A \\ B):\n"; // Формула: min(A, 1 - B)  -> То есть: A И (НЕ B)
    cout << "Результат:\t| ";
    for (int i = 0; i < n; i++) {
        double not_B = 1.0 - B[i];
        double res = min(A[i], not_B);
        cout << res << " ";
    }
    cout << "\n\n";

    cout << "5. Возведение в степень (для примера во 2ую):\n";
    cout << "Результат:\t| ";
    for (int i = 0; i < n; i++) cout << pow(A[i], 2) << " ";
    cout << "\n\n";

    cout << "6. Алгебраическая сумма [A + B - A*B]:\n";
    cout << "Результат:\t| ";
    for (int i = 0; i < n; i++) {
        double res = A[i] + B[i] - (A[i] * B[i]);
        cout << res << " ";
    }
    cout << "\n\n";

    cout << "7. Алгебраическое произведение [A * B]:\n";
    cout << "Результат:\t| ";
    for (int i = 0; i < n; i++) {
        double res = A[i] * B[i];
        cout << res << " ";
    }
    cout << "\n\n";

    cout << "8. Граничная сумма [min(1, A + B)]:\n";
    cout << "Результат:\t| ";
    for (int i = 0; i < n; i++) {
        double res = min(1.0, A[i] + B[i]);
        cout << res << " ";
    }
    cout << "\n\n";

    cout << "9. Симметрическая разность [ |A - B| ]:\n";
    cout << "Результат:\t| ";
    for (int i = 0; i < n; i++) {
        double res = fabs(A[i] - B[i]);
        cout << res << " ";
    }
    cout << "\n\n";


}
