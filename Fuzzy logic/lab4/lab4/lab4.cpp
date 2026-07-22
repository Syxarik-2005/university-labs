#include <iostream>
#include <vector>
#include <algorithm>
#include <iomanip>

using namespace std;

// функции проверки свойств (Таблица 3.2, стр. 83-84)

// 1. Рефлексивность (на главной диагонали только 1)
bool checkReflexive(const vector<vector<double>>& matrix, int n) {
    for (int i = 0; i < n; i++) {
        if (matrix[i][i] != 1.0) return false;
    }
    return true;
}

// 2. Антирефлексивность (на главной диагонали только 0)
bool checkAntireflexive(const vector<vector<double>>& matrix, int n) {
    for (int i = 0; i < n; i++) {
        if (matrix[i][i] != 0.0) return false;
    }
    return true;
}

// 3. Симметричность (матрица симметрична относительно главной диагонали: m[i][j] == m[j][i])
bool checkSymmetric(const vector<vector<double>>& matrix, int n) {
    for (int i = 0; i < n; i++) {
        for (int j = i + 1; j < n; j++) {
            if (matrix[i][j] != matrix[j][i]) return false;
        }
    }
    return true;
}

// 4. Антисимметричность (если элементы симметричны, то они обязаны быть равны 0)
bool checkAntisymmetric(const vector<vector<double>>& matrix, int n) {
    for (int i = 0; i < n; i++) {
        for (int j = i + 1; j < n; j++) {
            if (matrix[i][j] == matrix[j][i] && matrix[i][j] != 0.0) return false;
        }
    }
    return true;
}

// 5. Транзитивность ( J^2 <= J : квадратичная максиминная свертка не превышает саму матрицу)
bool checkTransitive(const vector<vector<double>>& matrix, int n) {
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            // Ищем элемент композиции: max_k( min(m[i][k], m[k][j]) )
            double max_min = 0.0;
            for (int k = 0; k < n; k++) {
                max_min = max(max_min, min(matrix[i][k], matrix[k][j]));
            }
            // Если опосредованная связь сильнее прямой, то отношение НЕ транзитивно
            if (max_min > matrix[i][j]) return false;
        }
    }
    return true;
}

// --- Функция для вывода матрицы на экран ---
void printMatrix(const vector<vector<double>>& matrix, int n) {
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            cout << setw(5) << matrix[i][j] << " ";
        }
        cout << "\n";
    }
}

// --- Вычисление композиции (максиминное произведение матриц J o J = J^2) ---
vector<vector<double>> composeMatrices(const vector<vector<double>>& A, const vector<vector<double>>& B, int n) {
    vector<vector<double>> C(n, vector<double>(n, 0.0)); // Результирующая матрица

    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            double max_min = 0.0;
            for (int k = 0; k < n; k++) {
                // Ищем минимум в паре, а затем максимум среди всех таких минимумов
                max_min = max(max_min, min(A[i][k], B[k][j]));
            }
            C[i][j] = max_min;
        }
    }
    return C;
}

int main() {
    setlocale(LC_ALL, "rus");

    // матрица из примера на стр. 86 (Отношение сходства)
    int n = 3;
    //vector<vector<double>> matrix = {
    //    {1.0, 0.3, 0.8, 0.6},
    //    {0.3, 1.0, 0.6, 0.5},
    //    {0.8, 0.6, 1.0, 0.2},
    //    {0.6, 0.5, 0.2, 1.0}
    //};

    // Матрица влияния:
    //  // Строка 0 - Босс, Строка 1 - Менеджер, Строка 2 - Рабочий
    //vector<vector<double>> matrix = {
    //    {0.0, 0.9, 0.8}, // Босс влияет на Менеджера (0.9) и на Рабочего (0.8)
    //    {0.0, 0.0, 0.7}, // Менеджер влияет на Рабочего (0.7)
    //    {0.5, 0.0, 0.0}  // Рабочий ни на кого не влияет
    //};// matrix[0][2] сделать равным 0.5. Транзитивности нет, потому что прямой путь (0.5) стал слабее косвенного (0.7), и правило сломалось

    vector<vector<double>> matrix = {
        {0.0, 0.9, 0.8},
        {0.0, 0.0, 0.7},
        {0.0, 0.0, 0.0}
    };

    cout << "1. Исходная матрица отношения ( J ):\n";
    printMatrix(matrix, n);
    cout << "\n";

    // --- Находим композицию J o J ---
    vector<vector<double>> J_squared = composeMatrices(matrix, matrix, n);

    cout << "2. Матрица композиции J o J ( J^2 ):\n";
    printMatrix(J_squared, n);
    cout << "\n";

    cout << "=== ЛАБОРАТОРНАЯ РАБОТА №4 ===\n";
    cout << "Анализ свойств нечетких бинарных отношений\n\n";

    cout << "Заданная матрица отношения:\n";
    printMatrix(matrix, n);
    cout << "\n";

    // --- 1 ЭТАП: Вычисляем базовые свойства ---
    bool isRef = checkReflexive(matrix, n);
    bool isARef = checkAntireflexive(matrix, n);
    bool isSym = checkSymmetric(matrix, n);
    bool isASym = checkAntisymmetric(matrix, n);
    bool isTrans = checkTransitive(matrix, n);

    cout << "--- Базовые свойства ---\n";
    cout << "Рефлексивность:\t\t" << (isRef ? "ДА" : "НЕТ") << "\n";
    cout << "Антирефлексивность:\t" << (isARef ? "ДА" : "НЕТ") << "\n";
    cout << "Симметричность:\t\t" << (isSym ? "ДА" : "НЕТ") << "\n";
    cout << "Антисимметричность:\t" << (isASym ? "ДА" : "НЕТ") << "\n";
    cout << "Транзитивность:\t\t" << (isTrans ? "ДА" : "НЕТ") << "\n\n";


    // --- 2 ЭТАП: Определяем КЛАСС ОТНОШЕНИЯ (по Таблице 3.3, стр. 84) ---
    cout << "--- Классификация отношения ---\n";

    // 1. Предпорядок
    if (isRef && isTrans)
        cout << "[+] Является отношением ПРЕДПОРЯДКА\n";

    // 2. Сходство
    if (isRef && isSym)
        cout << "[+] Является отношением СХОДСТВА\n";

    // 3. Несходство
    if (isARef && isSym)
        cout << "[+] Является отношением НЕСХОДСТВА\n";

    // 4. Подобие (эквивалентность)
    if (isRef && isSym && isTrans)
        cout << "[+] Является отношением ПОДОБИЯ (Эквивалентности)\n";

    // 5. Порядковое
    if (isRef && isASym)
        cout << "[+] Является ПОРЯДКОВЫМ отношением\n";

    // 6. Нестрогий порядок
    if (isRef && isASym && isTrans)
        cout << "[+] Является отношением НЕСТРОГОГО ПОРЯДКА\n";

    // 7. Строгий порядок
    if (isARef && isASym && isTrans)
        cout << "[+] Является отношением СТРОГОГО ПОРЯДКА\n";

    // Если никуда не подошло
    if (!isRef && !isARef && !isSym && !isASym && !isTrans) {
        cout << "Отношение не обладает ни одним из выраженных свойств (отношение общего вида).\n";
    }

}