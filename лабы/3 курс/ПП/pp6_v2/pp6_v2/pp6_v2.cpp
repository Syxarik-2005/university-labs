#include <iostream>
#include <thread>
#include <queue>
#include <Windows.h>
#include <mutex>
#include <string> 
#include <sstream> 
#include <condition_variable> 

using namespace std;

const size_t COUNT = 110;
const size_t NTHREADS = 5;
const size_t NUM_PRODUCERS = 2;
const size_t NUM_CONSUMERS = NTHREADS - NUM_PRODUCERS;
const long TOTAL_WORK_VOLUME = 11;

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
HANDLE hSemaphore_count;
volatile long work_producers = TOTAL_WORK_VOLUME;
mutex cout_mutex;

condition_variable cv_notifier; // "Колокольчик"
mutex cv_mutex;                 // Мьютекс для condition_variable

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

        WaitForSingleObject(hSemaphore_count, INFINITE);
        current_work_producers = work_producers;
        if (current_work_producers > 0) work_producers--;
        ReleaseSemaphore(hSemaphore_count, 1, NULL);

        if (current_work_producers <= 0) {
            // Если мы закончили работу, будим всех потребителей, 
            // чтобы они проверили условие выхода и не спали вечно.
            cv_notifier.notify_all();
            break;
        }

        size_t task_index = TOTAL_WORK_VOLUME - current_work_producers;
        Task task = { task_index * 10, min((task_index + 1) * 10, (size_t)COUNT) };
        this_thread::sleep_for(chrono::milliseconds(rand() % 5));

        {
            lock_guard<mutex> lock(cout_mutex);
            cout << "P" << id << " -> [" << task.first << "," << task.second << ") " << format_chunk_preview(arr, task.first, task.second) << "\n";
        }

        tasks_queue.push(task);

        // Уведомляем одного спящего потребителя, что появилась задача
        cv_notifier.notify_one();
    }
}

void consumer_task(int id, int* arr) {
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
                WaitForSingleObject(hSemaphore_count, INFINITE);
                global_count += local_count;
                ReleaseSemaphore(hSemaphore_count, 1, NULL);
            }
            this_thread::sleep_for(chrono::milliseconds(rand() % 10));
        }
        else {
            
            unique_lock<mutex> lock(cv_mutex);
            // Ждем ("спим"), пока:
            // 1. Очередь НЕ станет пустой (появилась задача)
            // ИЛИ
            // 2. Производители закончили работу (нужно выходить)
            cv_notifier.wait(lock, [] {
                return !tasks_queue.empty() || work_producers <= 0;
            });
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

    hSemaphore_count = CreateSemaphore(NULL, 1, 1, NULL);

    thread workers[NTHREADS];

    for (size_t i = 0; i < NTHREADS; ++i) {
        if (i < NUM_PRODUCERS) {
            workers[i] = thread(producer_task, i + 1, arr);
        }
        else {
            workers[i] = thread(consumer_task, i + 1, arr);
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