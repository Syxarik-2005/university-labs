#include <iostream>
#include <thread>
#include <queue>
#include <Windows.h>
#include <mutex>
#include <string> // Для std::string
#include <sstream> // Для std::stringstream

using namespace std;

const size_t COUNT = 110;
const size_t NTHREADS = 5;
const size_t NUM_PRODUCERS = 2;
const size_t NUM_CONSUMERS = NTHREADS - NUM_PRODUCERS;
const long TOTAL_WORK_VOLUME = 11; // 11 кусков по 10

using Task = pair<size_t, size_t>;

class ThreadSafeQueue {
private:
    queue<Task> q;
    HANDLE hSemaphore;
public:
    ThreadSafeQueue() { hSemaphore = CreateSemaphore(NULL, 1, 1, NULL); }
    ~ThreadSafeQueue() { CloseHandle(hSemaphore); }

    bool try_pop(Task& out) {
        WaitForSingleObject(hSemaphore, INFINITE);
        bool was_popped = false;
        if (!q.empty()) {
            out = q.front(); q.pop(); was_popped = true;
        }
        ReleaseSemaphore(hSemaphore, 1, NULL);
        return was_popped;
    }

    void push(const Task& task) {
        WaitForSingleObject(hSemaphore, INFINITE);
        q.push(task);
        ReleaseSemaphore(hSemaphore, 1, NULL);
    }

    bool empty() {
        WaitForSingleObject(hSemaphore, INFINITE);
        bool is_empty = q.empty();
        ReleaseSemaphore(hSemaphore, 1, NULL);
        return is_empty;
    }
};

// --- Глобальные разделяемые ресурсы ---
ThreadSafeQueue tasks_queue;
volatile long global_count = 0;
HANDLE hSemaphore_count; // Отдельный Семафор для защиты счетчиков
volatile long work_producers = TOTAL_WORK_VOLUME; // Общий объем работы
mutex cout_mutex; // Оставим std::mutex для cout

string format_chunk_preview(int* arr, size_t left, size_t right) {
    stringstream ss;
    ss << "{";
    size_t elements_to_show = min((size_t)3, right - left);
    for (size_t i = 0; i < elements_to_show; ++i) {
        ss << arr[left + i] << (i < elements_to_show - 1 ? ", " : "");
    }
    if (right - left > 3) {
        ss << ", ...";
    }
    ss << "}";
    return ss.str();
}

void producer_task(int id, int* arr) {
    while (true) {
        long current_work_producers;

        // Атомарно уменьшаем счетчик работы с помощью семафора на единичку
        WaitForSingleObject(hSemaphore_count, INFINITE);
        current_work_producers = work_producers;
        if (current_work_producers > 0) work_producers--;
        ReleaseSemaphore(hSemaphore_count, 1, NULL);

        if (current_work_producers <= 0) break; // работа закончилась

        size_t task_index = TOTAL_WORK_VOLUME - current_work_producers;
        Task task = { task_index * 10, min((task_index + 1) * 10, (size_t)COUNT) };
        this_thread::sleep_for(chrono::milliseconds(rand() % 5));

        {
            lock_guard<mutex> lock(cout_mutex);
            cout << "P" << id << " -> [" << task.first << "," << task.second << ") "<< format_chunk_preview(arr, task.first, task.second) << "\n";
        }
        tasks_queue.push(task);
    }
}

void consumer_task(int id, int* arr) {
    // Цикл работает, пока есть работа для производителей ИЛИ пока очередь не пуста
    while (work_producers > 0 || !tasks_queue.empty()) {
        Task current_task;
        if (tasks_queue.try_pop(current_task)) {
            {
                lock_guard<mutex> lock(cout_mutex);
                cout << " C" << id << " <- [" << current_task.first << "," << current_task.second << ") " << format_chunk_preview(arr, current_task.first, current_task.second) << "\n"; ;
            }

            long local_count = 0;
            for (size_t i = current_task.first; i < current_task.second; ++i) {
                if (i > 0 && i < COUNT - 1) {
                    if (arr[i - 1] == arr[i + 1]) local_count++;
                }
            }
            if (local_count > 0) {
                // Защищаем global_count с помощью Семафора
                WaitForSingleObject(hSemaphore_count, INFINITE);
                global_count += local_count;
                ReleaseSemaphore(hSemaphore_count, 1, NULL);
            }
            this_thread::sleep_for(chrono::milliseconds(rand() % 10));// Имитируем "тяжелую" обработку задачи
        }
        else {
            // Если очередь пуста, но работа еще МОЖЕТ появиться, немного "спим"
            this_thread::sleep_for(chrono::milliseconds(1));
        }
    }
}

void init_array(int* arr) {
    for (size_t i = 0; i < COUNT; ++i) {
        arr[i] = rand() % 20;
    }
}
void print_array(int* arr) {
    cout << "Generated array:\n";
    for (size_t i = 0; i < COUNT; ++i) {
        cout << arr[i] << " ";
    }
    cout << "\n\n";
}

int main() {
    setlocale(LC_ALL, "Russian");
    int arr[COUNT]{};
    srand(time(0));
    init_array(arr); 
    print_array(arr);

    // Создаем семафор для global_count и work_producers
    hSemaphore_count = CreateSemaphore(NULL, 1, 1, NULL);

    thread workers[NTHREADS];

    for (size_t i = 0; i < NTHREADS; ++i) {
        if (i < NUM_PRODUCERS) {
            workers[i] = thread(producer_task, i+1, arr);
        }
        else {
            workers[i] = thread(consumer_task, i+1, arr);
        }
    }

    for (size_t i = 0; i < NTHREADS; ++i) {
        workers[i].join();
    }

    cout << "\nFinal result: " << global_count << endl;

    CloseHandle(hSemaphore_count);
    cin.get();
    return 0;
}