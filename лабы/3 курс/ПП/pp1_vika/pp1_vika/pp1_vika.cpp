#include <iostream>
#include <vector>    // Используем vector для удобного создания матрицы
#include <Windows.h>
#include <process.h> // Для _beginthreadex, _endthreadex
#include <ctime>

using namespace std;

// --- Глобальные константы и переменные ---
const size_t NTHREADS = 4; // Количество потоков
DWORD mainid;              // Переменная для хранения ID главного потока

/**
 * \brief Структура для передачи всей необходимой информации в поток.
 */
struct INFORM {
    vector<vector<int>>* matrix; // Указатель на матрицу
    size_t left, right;          // "Плоские" границы для обработки (от и до)
    int K;                       // Число, на которое проверяем кратность
    int count{};                 // Сюда поток запишет свой результат
};

/**
 * \brief Однопоточная (последовательная) версия для проверки.
 */
int count_non_divisible_nonparallel(const vector<vector<int>>& matrix, int K) {
    int count = 0;
    for (const auto& row : matrix) {
        for (int element : row) {
            if (element % K != 0) {
                count++;
            }
        }
    }
    return count;
}

/**
 * \brief Функция, которую будет выполнять каждый поток.
 */
unsigned __stdcall count_thread_func(void* arg) {
    INFORM* inform = (INFORM*)arg;
    inform->count = 0;

    // Получаем количество столбцов в матрице. Это нужно для вычисления 2D-координат.
    size_t cols = inform->matrix->at(0).size();

    // Поток итерируется по своему "плоскому" диапазону [left, right)
    for (size_t i = inform->left; i < inform->right; ++i) {
        // --- Ключевая логика: конвертация "плоского" индекса в 2D-координаты ---
        size_t row = i / cols; // Целочисленное деление дает номер строки
        size_t col = i % cols; // Остаток от деления дает номер столбца

        // Получаем элемент и проверяем условие
        int element = inform->matrix->at(row).at(col);
        if (element % inform->K != 0) {
            inform->count++;
        }
    }

    // Каждый поток сообщает о проделанной работе
    // (Этот вывод может перемешиваться, т.к. нет синхронизации - это нормально для Лабы 1)
    cout << "Thread ID: " << ::GetCurrentThreadId()
        << " | processed elements from " << inform->left << " to " << inform->right
        << " | found " << inform->count << " numbers.\n";

    // Завершаем поток, если он не главный
    if (::GetCurrentThreadId() != mainid) {
        _endthreadex(0);
    }
    return 0;
}

/**
 * \brief Параллельное решение задачи.
 */
int count_non_divisible_parallel(const vector<vector<int>>& matrix, int K) {
    size_t rows = matrix.size();
    if (rows == 0) return 0;
    size_t cols = matrix[0].size();
    size_t total_elements = rows * cols;

    HANDLE threads[NTHREADS - 1]{};
    INFORM informs[NTHREADS];
    size_t chunk = total_elements / NTHREADS;

    // --- ЭТАП 1: Подготовка данных для всех потоков ---
    for (size_t i = 0; i < NTHREADS; ++i) {
        informs[i].matrix = (vector<vector<int>>*) & matrix; // Передаем указатель
        informs[i].K = K;
        informs[i].count = 0;
        informs[i].left = chunk * i;
        informs[i].right = (i == NTHREADS - 1) ? total_elements : chunk * (i + 1);
    }

    // --- ЭТАП 2: Запуск N-1 дочерних потоков ---
    for (size_t i = 0; i < NTHREADS - 1; ++i) {
        threads[i] = (HANDLE)_beginthreadex(nullptr, 0, &count_thread_func, &informs[i], 0, nullptr);
    }

    // --- ЭТАП 3: Главный поток выполняет свою часть работы ---
    count_thread_func((void*)&informs[NTHREADS - 1]);

    // --- ЭТАП 4: Ожидание завершения дочерних потоков ---
    WaitForMultipleObjects(NTHREADS - 1, threads, true, INFINITE);

    // --- ЭТАП 5: Сбор результатов ---
    int global_count = 0;
    for (int i = 0; i < NTHREADS; ++i) {
        global_count += informs[i].count;
    }

    // --- ЭТАП 6: Очистка ресурсов ---
    for (int i = 0; i < NTHREADS - 1; ++i) {
        if (threads[i] != NULL) {
            CloseHandle(threads[i]);
        }
    }
    return global_count;
}

int main()
{
    setlocale(LC_ALL, "Russian");
    mainid = ::GetCurrentThreadId(); // Сохраняем ID главного потока в самом начале

    size_t rows, cols;
    int K;

    cout << "Введите количество строк матрицы: ";
    cin >> rows;
    cout << "Введите количество столбцов матрицы: ";
    cin >> cols;
    cout << "Введите число K (для проверки кратности): ";
    cin >> K;

    if (K == 0) {
        cout << "Ошибка: деление на 0 невозможно.\n";
        return 1;
    }

    vector<vector<int>> matrix(rows, vector<int>(cols));

    srand(time(0));
    cout << "\nСгенерированная матрица:\n";
    for (size_t i = 0; i < rows; ++i) {
        for (size_t j = 0; j < cols; ++j) {
            matrix[i][j] = rand() % 100; // Числа от 0 до 99
            cout << matrix[i][j] << "\t";
        }
        cout << "\n";
    }

    cout << "\n--- Однопоточное выполнение ---\n";
    int non_parallel_result = count_non_divisible_nonparallel(matrix, K);
    cout << "Результат: " << non_parallel_result << "\n";

    cout << "\n--- Параллельное выполнение ---\n";
    cout << "Master Thread ID: " << mainid << "\n";
    int parallel_result = count_non_divisible_parallel(matrix, K);
    cout << "\nОбщий результат: " << parallel_result << "\n\n";

    return 0;
}














































#include <iostream>  // Для ввода-вывода (cout, cin)
#include <future>    // Для асинхронного программирования (async, future)
#include <Windows.h> // Для GetTickCount() - получения времени системы

using namespace std; // Используем стандартное пространство имен

// Константы программы
const size_t ROWS = 10;      // Количество строк в матрице
const size_t COLS = 11;      // Количество столбцов в матрице
const size_t COUNT = ROWS * COLS; // Общее количество элементов (110)
const size_t NTHREADS = 4;   // Количество потоков для параллельных вычислений
const int DIVISOR = 7;       // Делитель для проверки неделимости элементов

void count_non_divisible(int* matrix)
{

    int non_parallel_count{};
    for (size_t i{}; i < COUNT; ++i)

        if (matrix[i] % DIVISOR != 0)
            ++non_parallel_count; 

    cout << "Non-parallel count = " << non_parallel_count << '\n';

    future<int> thr[NTHREADS - 1]{};

   
    size_t chunk{ COUNT / NTHREADS }; // 110 / 4 = 27 элементов на поток

  
    for (size_t i{}; i < NTHREADS - 1; ++i)
    {
        
        thr[i] = async(launch::async, [matrix, chunk, i]() {
            
            int count{};
            
            for (size_t j = chunk * i; j < chunk * (i + 1); ++j)
                if (matrix[j] % DIVISOR != 0)
                    ++count;
            return count; 
            });
    }

   
    int parallel_count{};
   
    for (size_t i = chunk * (NTHREADS - 1); i < COUNT; ++i)
        if (matrix[i] % DIVISOR != 0)
            ++parallel_count;

    
    for (int i{}; i < NTHREADS - 1; ++i)
       
        parallel_count += thr[i].get();

    cout << "Parallel count = " << parallel_count << '\n';
}

void init_matrix(int* matrix)
{
    for (size_t i{}; i < COUNT; ++i)
        matrix[i] = rand() % 100 + 1;
}

void print_matrix(int* matrix)
{
   
    cout << "Matrix:\n";
    for (size_t i = 0; i < ROWS; ++i)
    {
        for (size_t j = 0; j < COLS; ++j)
            cout << matrix[i * COLS + j] << '\t';
        cout << '\n';
    }
}

int main()
{
    
    int matrix[COUNT]{};
    srand(GetTickCount());

    init_matrix(matrix);
    print_matrix(matrix);

 
    cout << "\nDivisor: " << DIVISOR << '\n';
    cout << "Total elements: " << COUNT << '\n';

    count_non_divisible(matrix);

    return 0;
}