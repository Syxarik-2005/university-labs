#include <iostream>
#include <thread>
#include <stack>      // Для std::stack
#include <vector>     // Для удобной работы с матрицей
#include <atomic>     // Для std::atomic
#include <Windows.h>  // ОБЯЗАТЕЛЕН для CRITICAL_SECTION

using namespace std;

// --- Глобальные константы ---
const size_t NTHREADS = 4;
const size_t CHUNK_SIZE = 20; // Можно настроить размер одной задачи

// --- Тип задачи (диапазон "плоских" индексов) ---
using Task = pair<size_t, size_t>;

// --- Потокобезопасная обертка над стеком с использованием CRITICAL_SECTION ---
class ThreadSafeStack {
private:
    stack<Task> s;
    CRITICAL_SECTION cs; // "Замок" для защиты стека

public:
    // Конструктор: Инициализируем критическую секцию
    ThreadSafeStack() {
        InitializeCriticalSection(&cs);
    }

    // Деструктор: Освобождаем ресурсы
    ~ThreadSafeStack() {
        DeleteCriticalSection(&cs);
    }

    // Метод для безопасного извлечения задачи
    bool try_pop(Task& out) {
        EnterCriticalSection(&cs); // "Пролог": Захватываем замок

        // --- Начало Критической Секции ---
        bool was_popped = false;
        if (!s.empty()) {
            out = s.top(); // Для стека - top()
            s.pop();
            was_popped = true;
        }
        // --- Конец Критической Секции ---

        LeaveCriticalSection(&cs); // "Эпилог": Освобождаем замок
        return was_popped;
    }

    // Метод для добавления задачи
    void push(const Task& task) {
        EnterCriticalSection(&cs);
        s.push(task);
        LeaveCriticalSection(&cs);
    }
};

// --- Глобальные разделяемые ресурсы ---
ThreadSafeStack tasks_stack;
atomic<int> global_count(0);

void worker_task(vector<vector<int>>* matrix, int K) {
    size_t cols = matrix->at(0).size(); // Получаем кол-во столбцов для вычислений
    Task current_task;

    while (tasks_stack.try_pop(current_task)) {
        int local_count = 0;
        for (size_t i = current_task.first; i < current_task.second; ++i) {
            // Конвертация "плоского" индекса в 2D-координаты
            size_t row = i / cols;
            size_t col = i % cols;

            if (matrix->at(row).at(col) % K != 0) {
                local_count++;
            }
        }
        if (local_count > 0) {
            global_count += local_count; // Атомарное сложение
        }
    }
}

int count_parallel(vector<vector<int>>& matrix, int K) {
    global_count.store(0);
    Task dummy;
    while (tasks_stack.try_pop(dummy)); // Очистка стека

    size_t rows = matrix.size();
    if (rows == 0) return 0;
    size_t cols = matrix[0].size();
    size_t total_elements = rows * cols;

    // Главный поток нарезает задачи и кладёт в стек наш который если че
    for (size_t i = 0; i < total_elements; i += CHUNK_SIZE) {
        tasks_stack.push({ i, min(i + CHUNK_SIZE, total_elements) });
    }

    // Запускаем N-1 дочерний поток
    thread threads[NTHREADS - 1]{};
    for (size_t i = 0; i < NTHREADS - 1; ++i) {
        threads[i] = thread(worker_task, &matrix, K);
    }
    // Главный поток тоже работат
    worker_task(&matrix, K);

    // Ожидание
    for (size_t i = 0; i < NTHREADS - 1; ++i) {
        threads[i].join();
    }

    return global_count.load();
}

int count_nonparallel(const vector<vector<int>>& matrix, int K) {
    int count = 0;
    for (const auto& row : matrix) {
        for (int element : row) {
            if (element % K != 0) count++;
        }
    }
    return count;
}
void init_matrix(vector<vector<int>>& matrix) {
    for (auto& row : matrix) {
        for (int& element : row) {
            element = rand() % 100;
        }
    }
}

int main() {
    setlocale(LC_ALL, "Russian");
    srand(time(0));

    size_t rows, cols;
    int K;
    cout << "Введите количество строк и столбцов: ";
    cin >> rows >> cols;
    cout << "Введите число K для проверки кратности: ";
    cin >> K;

    vector<vector<int>> matrix(rows, vector<int>(cols));
    init_matrix(matrix);

    cout << "\n--- Non-parallel ---\n";
    int non_parallel_result = count_nonparallel(matrix, K);
    cout << "Result: " << non_parallel_result << "\n\n";

    cout << "--- Parallel (Task Pool with Stack and CriticalSection) ---\n";
    int parallel_result = count_parallel(matrix, K);
    cout << "Aggregated result: " << parallel_result << "\n\n";

    cout << "================================\n";
    cout << "Final comparison:\n";
    cout << "Non-parallel result = " << non_parallel_result << '\n';
    cout << "Parallel result     = " << parallel_result << '\n';
    cout << "================================\n";

    cin.get(); cin.get();
    return 0;
}