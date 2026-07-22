#include <iostream>
#include <omp.h>
#include <ctime>
#include <cstdlib>

using namespace std;

// --- Глобальные константы ---
const int ROWS = 10;
const int COLS = 15;
const int NTHREADS = 4;
const int K = 3; // Число, на которое проверяем некратность

// ====================================================================
// --- БАЗОВАЯ (НЕПАРАЛЛЕЛЬНАЯ) ФУНКЦИЯ ДЛЯ СРАВНЕНИЯ ---
// ====================================================================
int count_non_multiples_serial(int** matrix) {
    if (K == 0) return 0; // Защита от деления на 0

    int count = 0;
    int total_elements = ROWS * COLS;

    for (int i = 0; i < total_elements; ++i) {
        int row = i / COLS; // Вычисляем строку по плоскому индексу
        int col = i % COLS; // Вычисляем столбец по плоскому индексу

        if (matrix[row][col] % K != 0) {
            count++;
        }
    }
    return count;
}

// ====================================================================
// --- ЛАБОРАТОРНАЯ РАБОТА №1 (Независимые потоки, массив results) ---
// ====================================================================
int count_non_multiples_omp_lab1(int** matrix) {
    if (K == 0) return 0;

    // 1. Устанавливаем количество потоков
    omp_set_num_threads(NTHREADS);

    int global_count = 0;

    // 2. Массив локальных результатов (у каждого потока своя ячейка)
    int results[NTHREADS]{};

    int total_elements = ROWS * COLS;

    // 3. Открываем параллельный регион (FORK)
#pragma omp parallel
    {
        // Локальная переменная (своя независимая копия у каждого потока)
        int local_count = 0;

        // 4. Распараллеливаем цикл ПО ЭЛЕМЕНТАМ 
        // (Один общий цикл от 0 до ROWS*COLS)
#pragma omp for
        for (int i = 0; i < total_elements; ++i) {
            // Математический трюк: конвертируем 1D индекс в 2D координаты
            int row = i / COLS;
            int col = i % COLS;

            // Проверка на некратность числу K
            if (matrix[row][col] % K != 0) {
                local_count++;
            }
        }

        // Получаем системный номер потока
        int thread_num = omp_get_thread_num();

        // 5. Критическая секция только для вывода в консоль
#pragma omp critical
        {
            cout << "Thread ID: " << thread_num << " found " << local_count << " elements.\n";
        }

        // 6. Записываем результат в свою личную ячейку массива
        results[thread_num] = local_count;

    } // JOIN - неявный барьер, все потоки ждут друг друга

    // 7. Мастер-поток (Thread 0) собирает итоговую сумму
    for (int i = 0; i < NTHREADS; ++i) {
        global_count += results[i];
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

    // Создание C-style двумерного массива (матрицы)
    int** matrix = new int* [ROWS];
    for (int i = 0; i < ROWS; ++i) {
        matrix[i] = new int[COLS];
    }
    init_matrix(matrix);

    cout << "Checking for non-multiples of K = " << K << "\n\n";

    cout << "--- Sequential execution ---\n";
    int seq_res = count_non_multiples_serial(matrix);
    cout << "Result: " << seq_res << "\n\n";

    cout << "--- OpenMP Parallel execution (Lab 1 style) ---\n";
    int lab1_res = count_non_multiples_omp_lab1(matrix);
    cout << "Aggregated Result: " << lab1_res << "\n\n";

    // Очистка памяти
    for (int i = 0; i < ROWS; ++i) {
        delete[] matrix[i];
    }
    delete[] matrix;

    cin.get();
}