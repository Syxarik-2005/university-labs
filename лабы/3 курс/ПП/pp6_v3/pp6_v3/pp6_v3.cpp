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
const int CHUNK_SIZE = 10; // Размер одного куска данных
const long TOTAL_WORK_VOLUME = COUNT / CHUNK_SIZE; // 11 кусков


struct DataChunk {
    int id;                  // Номер куска
    int data[CHUNK_SIZE];    // Копия данных из главного массива
};


class ThreadSafeQueue {
private:
    queue<DataChunk> q;
    HANDLE hSemaphore;
public:
    ThreadSafeQueue() { hSemaphore = CreateSemaphore(NULL, 1, 1, NULL); }
    ~ThreadSafeQueue() { CloseHandle(hSemaphore); }

    bool try_pop(DataChunk& out) {
        WaitForSingleObject(hSemaphore, INFINITE);
        bool was_popped = false;
        if (!q.empty()) {
            out = q.front(); q.pop(); was_popped = true;
        }
        ReleaseSemaphore(hSemaphore, 1, NULL);
        return was_popped;
    }

    void push(const DataChunk& chunk) {
        WaitForSingleObject(hSemaphore, INFINITE);
        q.push(chunk);
        ReleaseSemaphore(hSemaphore, 1, NULL);
    }

    bool empty() {
        //WaitForSingleObject(hSemaphore, INFINITE);
        bool is_empty = q.empty();
        ///ReleaseSemaphore(hSemaphore, 1, NULL);
        return is_empty;
    }
};

ThreadSafeQueue tasks_queue;
volatile long global_count = 0;
HANDLE hSemaphore_count;
volatile long work_producers = TOTAL_WORK_VOLUME;
mutex cout_mutex;

condition_variable cv_notifier; // "Колокольчик"
mutex cv_mutex;                 // Мьютекс для condition_variable


string format_chunk_preview(const int* local_arr) {
    stringstream ss;
    ss << "{";
    for (size_t i = 0; i < 3; ++i) { 
        ss << local_arr[i] << ", ";
    }
    ss << "...}";
    return ss.str();
}

// Принимает глобальный массив, вырезает из него кусок и кладет в очередь
void producer_task(int id, int* source_arr) {
    while (true) {
        long current_work_producers;

        WaitForSingleObject(hSemaphore_count, INFINITE);
        current_work_producers = work_producers;
        if (current_work_producers > 0) work_producers--;
        ReleaseSemaphore(hSemaphore_count, 1, NULL);

        if (current_work_producers <= 0) {
            cv_notifier.notify_all();
            break;
        }

        // 1. Вычисляем индексы
        size_t task_index = TOTAL_WORK_VOLUME - current_work_producers;
        size_t start_idx = task_index * CHUNK_SIZE;

        // 2. Создаем структуру и КОПИРУЕМ данные
        DataChunk chunk;
        chunk.id = (int)task_index;

        for (int i = 0; i < CHUNK_SIZE; ++i) {
            if (start_idx + i < COUNT) {
                chunk.data[i] = source_arr[start_idx + i];
            }
            else {
                chunk.data[i] = 0; // На случай выхода за границы
            }
        }

        this_thread::sleep_for(chrono::milliseconds(rand() % 5));

        {
            lock_guard<mutex> lock(cout_mutex);
            // Выводим информацию о том, что скопировали
            cout << "P" << id << " -> Extracted Chunk #" << chunk.id << " " << format_chunk_preview(chunk.data) << "\n";
        }

        // 3. Кладем ГОТОВЫЙ КУСОК в очередь
        tasks_queue.push(chunk);

        cv_notifier.notify_one();
    }
}

void consumer_task(int id) {
    while (work_producers > 0 || !tasks_queue.empty()) {
        DataChunk current_chunk;

        if (tasks_queue.try_pop(current_chunk)) {
            {
                lock_guard<mutex> lock(cout_mutex);
                cout << " C" << id << " <- Process Chunk #" << current_chunk.id << " " << format_chunk_preview(current_chunk.data) << "\n"; ;
            }

            long local_count = 0;
            
            for (size_t i = 1; i < CHUNK_SIZE - 1; ++i) {
                if (current_chunk.data[i - 1] == current_chunk.data[i + 1]) {
                    local_count++;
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
    cout << "Global Source Array:\n";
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
            // Продюсерам передаем массив, чтобы они из него копировали
            workers[i] = thread(producer_task, i + 1, arr);
        }
        else {
            // Потребителям массив НЕ передаем, они получают данные из очереди
            workers[i] = thread(consumer_task, i + 1);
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