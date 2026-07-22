#include <iostream>
#include <omp.h>
#include <ctime>
#include <cstdlib>

using namespace std;

// --- Глобальные константы ---
const int ROWS = 10;
const int COLS = 15;
const int NTHREADS = 4;
const int K = 3; // Ищем элементы, НЕ КРАТНЫЕ этому числу

// ====================================================================
// --- БАЗОВАЯ (НЕПАРАЛЛЕЛЬНАЯ) ФУНКЦИЯ ДЛЯ СРАВНЕНИЯ ---
// ====================================================================
int count_non_multiples_serial(int** matrix) {
    if (K == 0) return 0;

    int count = 0;
    int total_elements = ROWS * COLS;

    for (int i = 0; i < total_elements; ++i) {
        int row = i / COLS;
        int col = i % COLS;

        if (matrix[row][col] % K != 0) {
            count++;
        }
    }
    return count;
}

// ====================================================================
// --- ЛАБОРАТОРНАЯ РАБОТА №2 (Взаимодействующие потоки, REDUCTION) ---
// ====================================================================
int count_non_multiples_omp_lab2(int** matrix) {
    if (K == 0) return 0;

    omp_set_num_threads(NTHREADS);

    // Наша ОБЩАЯ переменная, в которую будут писать все потоки
    int global_count = 0;

    int total_elements = ROWS * COLS;

    // Вся "магия" синхронизации находится в параметре reduction(+:global_count).
    // OpenMP сам разделит цикл for между потоками и безопасно соберет сумму.
#pragma omp parallel for reduction(+:global_count)
    for (int i = 0; i < total_elements; ++i) {

        // Математический трюк: конвертируем 1D индекс в 2D координаты
        // Это необходимо для "распараллеливания по элементам", как сказано в задании
        int row = i / COLS;
        int col = i % COLS;

        if (matrix[row][col] % K != 0) {
            // Пишем прямо в общую переменную! Без reduction тут была бы ошибка гонки данных.
            global_count++;
        }
    }

    return global_count;
}

// --- Вспомогательные функции ---
void init_matrix(int** matrix) {
    for (int i = 0; i < ROWS; ++i) {
        for (int j = 0; j < COLS; ++j) {
            matrix[i][j] = rand() % 100;
        }
    }
}

int main() {
    setlocale(LC_ALL, "Russian");
    srand(time(0));

    // Создание динамического C-style двумерного массива
    int** matrix = new int* [ROWS];
    for (int i = 0; i < ROWS; ++i) {
        matrix[i] = new int[COLS];
    }
    init_matrix(matrix);

    cout << "Task: Find non-multiples of K = " << K << "\n\n";

    cout << "--- Sequential execution (Эталон) ---\n";
    int seq_res = count_non_multiples_serial(matrix);
    cout << "Result: " << seq_res << "\n\n";

    cout << "--- OpenMP Lab 2 (Reduction) ---\n";
    int lab2_res = count_non_multiples_omp_lab2(matrix);
    cout << "Result: " << lab2_res << "\n\n";

    // Очистка памяти
    for (int i = 0; i < ROWS; ++i) {
        delete[] matrix[i];
    }
    delete[] matrix;
}