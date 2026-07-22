#include <iostream>
#include <thread>
#include <queue>
#include <mutex>
#include <atomic>
#include <vector>

using namespace std;

// --- Глобальные константы ---
const size_t COUNT = 110;
const size_t NTHREADS = 4;
const size_t CHUNK_SIZE = 10;

// --- Тип задачи ---
using Task = pair<size_t, size_t>;

// --- Потокобезопасная Очередь ---
class ThreadSafeQueue {
private:
    queue<Task> q;
    mutex mtx; // "Замок" для защиты очереди
public:
    bool try_pop(Task& out) {
        lock_guard<mutex> lock(mtx); // RAII-обертка для безопасности
        if (q.empty()) {
            return false;
        }
        out = q.front();
        q.pop();
        return true;
    }
    void push(const Task& task) {
        lock_guard<mutex> lock(mtx);
        q.push(task);
    }
};

// --- Глобальные разделяемые ресурсы ---
ThreadSafeQueue tasks_queue;
atomic<bool> is_sorted_global; // Наш глобальный "вердикт"

void worker_task(int* arr) {
    Task current_task;
    // Цикл продолжается, ПОКА задачи есть И ПОКА никто не нашел ошибку
    while (is_sorted_global.load() && tasks_queue.try_pop(current_task)) {
        size_t left = current_task.first;
        size_t right = current_task.second;

        // Проверяем "стык" между предыдущим и текущим чанком
        if (left > 0 && arr[left - 1] > arr[left]) {
            is_sorted_global.store(false);
            return; // Нашли ошибку, выходим
        }

        // Проверяем внутреннюю часть чанка
        for (size_t i = left; i < right - 1; ++i) {
            if (arr[i] > arr[i + 1]) {
                is_sorted_global.store(false);
                return; // Нашли ошибку, выходим
            }
        }
    }
}

bool is_sorted_parallel(int* arr) {
    is_sorted_global.store(true); // Изначально считаем, что массив отсортирован
    Task dummy;
    while (tasks_queue.try_pop(dummy)); // Очистка очереди

    // нарезаем задачи
    for (size_t i = 0; i < COUNT; i += CHUNK_SIZE) {
        tasks_queue.push({ i, min(i + CHUNK_SIZE, COUNT) });
    }

    // запускаем N-1 дочерний поток
    thread threads[NTHREADS - 1]{};
    for (size_t i = 0; i < NTHREADS - 1; ++i) {
        threads[i] = thread(worker_task, arr);
    }
    // Главный поток тоже работает
    worker_task(arr);

    // Ожидание
    for (size_t i = 0; i < NTHREADS - 1; ++i) {
        threads[i].join();
    }

    return is_sorted_global.load();
}

bool is_sorted_nonparallel(int* arr) {
    for (size_t i = 0; i < COUNT - 1; ++i) {
        if (arr[i] > arr[i + 1]) return false;
    }
    return true;
}
void init_array(int* arr, bool sorted) {
    if (sorted) {
        for (size_t i = 0; i < COUNT; ++i) arr[i] = i;
    }
    else {
        for (size_t i = 0; i < COUNT; ++i) arr[i] = rand() % 100;
        // Гарантированно создаем ошибку для теста
        if (COUNT > 10) arr[5] = 100; arr[6] = 10;
    }
}

int main() {
    setlocale(LC_ALL, "Russian");
    srand(time(0));
    int arr[COUNT]{};

    // Тест 1: Заведомо отсортированный массив
    cout << "--- Проверка на отсортированном массиве ---\n";
    init_array(arr, true);
    bool non_parallel_result1 = is_sorted_nonparallel(arr);
    bool parallel_result1 = is_sorted_parallel(arr);
    cout << "Non-parallel result: " << (non_parallel_result1 ? "Sorted" : "Not Sorted") << endl;
    cout << "Parallel result:     " << (parallel_result1 ? "Sorted" : "Not Sorted") << endl << endl;

    // Тест 2: Заведомо неотсортированный массив
    cout << "--- Проверка на неотсортированном массиве ---\n";
    init_array(arr, false);
    bool non_parallel_result2 = is_sorted_nonparallel(arr);
    bool parallel_result2 = is_sorted_parallel(arr);
    cout << "Non-parallel result: " << (non_parallel_result2 ? "Sorted" : "Not Sorted") << endl;
    cout << "Parallel result:     " << (parallel_result2 ? "Sorted" : "Not Sorted") << endl;

    cin.get();
    return 0;
}