#include <iostream>
#include <thread>
#include <queue>
#include <Windows.h>
#include <mutex>
#include <string> 
#include <sstream> 
#include <condition_variable> 

using namespace std;

// === КОНСТАНТЫ ===
const size_t COUNT = 110;
const size_t NTHREADS = 5;
const size_t NUM_PRODUCERS = 2;
const size_t NUM_CONSUMERS = NTHREADS - NUM_PRODUCERS;
const int CHUNK_SIZE = 10;
const long TOTAL_WORK_VOLUME = COUNT / CHUNK_SIZE; // 11 кусков

// === ГЛОБАЛЬНЫЕ СЧЕТЧИКИ ===
volatile long work_producers = TOTAL_WORK_VOLUME; // Сколько надо создать
volatile long work_consumers = TOTAL_WORK_VOLUME; // Сколько надо обработать
volatile long global_count = 0; // Результат

// Мьютекс для консоли
HANDLE hConsoleMutex;

// === СРЕДСТВА СИНХРОНИЗАЦИИ (Lab 6) ===
condition_variable cv_notifier;
mutex cv_mutex;

struct DataChunk {
    int id;
    int data[CHUNK_SIZE];
};

// === ОЧЕРЕДЬ (Lab 5: Семафор) ===
class ThreadSafeQueue {
private:
    queue<DataChunk> q;
    HANDLE hSemaphore;

public:
    ThreadSafeQueue() {
        hSemaphore = CreateSemaphore(NULL, 1, 1, NULL);
    }
    ~ThreadSafeQueue() {
        CloseHandle(hSemaphore);
    }

    // Возвращает true, если элемент взят, false - если очередь пуста
    bool try_pop(DataChunk& out) {
        WaitForSingleObject(hSemaphore, INFINITE);
        bool res = false;
        if (!q.empty()) {
            out = q.front();
            q.pop();
            res = true;
        }
        ReleaseSemaphore(hSemaphore, 1, NULL);
        return res;
    }

    void push(const DataChunk& chunk) {
        WaitForSingleObject(hSemaphore, INFINITE);
        q.push(chunk);
        ReleaseSemaphore(hSemaphore, 1, NULL);
    }

    bool is_empty_unsafe() {
        WaitForSingleObject(hSemaphore, INFINITE);
        bool e = q.empty();
        ReleaseSemaphore(hSemaphore, 1, NULL);
        return e;
    }
};

ThreadSafeQueue tasks_queue;

string format_chunk_preview(const int* local_arr) {
    stringstream ss;
    ss << "{";
    for (size_t i = 0; i < 3 && i < CHUNK_SIZE; ++i) {
        ss << local_arr[i] << ", ";
    }
    ss << "...}";
    return ss.str();
}

// === ПРОИЗВОДИТЕЛЬ (Остался прежним) ===
void producer_task(int id, int* source_arr) {
    long current_index;

    // Берет "билет" на создание задачи
    while ((current_index = InterlockedDecrement(&work_producers)) >= 0) {

        size_t start_idx = current_index * CHUNK_SIZE;

        DataChunk chunk;
        chunk.id = (int)current_index;

        for (int i = 0; i < CHUNK_SIZE; ++i) {
            if (start_idx + i < COUNT) chunk.data[i] = source_arr[start_idx + i];
            else chunk.data[i] = 0;
        }

        this_thread::sleep_for(chrono::milliseconds(10 + rand() % 10));

        WaitForSingleObject(hConsoleMutex, INFINITE);
        cout << "P" << id << " -> Push Chunk #" << chunk.id << " " << format_chunk_preview(chunk.data) << "\n";
        ReleaseMutex(hConsoleMutex);

        tasks_queue.push(chunk);

        // Сигналим, что есть работа
        cv_notifier.notify_one();
    }
    cv_notifier.notify_all();
}

// === ПОТРЕБИТЕЛЬ (НОВАЯ ЛОГИКА) ===
void consumer_task(int id) {
    while (true) {
        // 1. Пытаемся взять талончик (уменьшаем счетчик)
        long ticket = InterlockedDecrement(&work_consumers);

        if (ticket < 0) {
            // Если талонов нет (< 0), значит вся работа глобально закончилась. Выходим.
            break;
        }

        // 2. Талон взяли (ticket >= 0). Пытаемся взять реальные данные из очереди.
        DataChunk current_chunk;

        if (tasks_queue.try_pop(current_chunk)) {
            // === УСПЕХ: Талон есть, данные есть ===

            WaitForSingleObject(hConsoleMutex, INFINITE);
            cout << "   C" << id << " <- Pop Chunk #" << current_chunk.id << " " << format_chunk_preview(current_chunk.data) << "\n";
            ReleaseMutex(hConsoleMutex);

            // Обработка (Вариант 9: Равные соседи)
            long local_count = 0;
            for (size_t i = 1; i < CHUNK_SIZE - 1; ++i) {
                if (current_chunk.data[i - 1] == current_chunk.data[i + 1]) {
                    local_count++;
                }
            }

            if (local_count > 0) {
                InterlockedExchangeAdd(&global_count, local_count);
            }

            this_thread::sleep_for(chrono::milliseconds(20 + rand() % 20));
        }
        else {
            // === ПРОВАЛ: Талон взяли, а очередь пуста ===
            // (Производитель еще не успел положить)

            // 3. ВОЗВРАЩАЕМ БИЛЕТИК НАЗАД!
            // Увеличиваем счетчик обратно, чтобы кто-то другой (или мы же) забрали эту работу позже.
            InterlockedIncrement(&work_consumers);

            // 4. Ждем сигнала, чтобы не крутиться вхолостую (CPU usage optimization)
            // Мы "уходим" спать, пока не появится новая работа.
            unique_lock<mutex> lock(cv_mutex);
            cv_notifier.wait(lock, [] {
                // Просыпаемся если очередь не пуста ИЛИ если работа кончилась совсем
                return !tasks_queue.is_empty_unsafe() || work_producers < 0;
                });
        }
    }
}

void init_array(int* arr) {
    for (size_t i = 0; i < COUNT; ++i) arr[i] = rand() % 5;
}
void print_array(int* arr) {
    cout << "Global Source Array:\n";
    for (size_t i = 0; i < COUNT; ++i) cout << arr[i] << " ";
    cout << "\n\n";
}

int main() {
    setlocale(LC_ALL, "Russian");
    srand((unsigned)time(0));

    int arr[COUNT]{};
    init_array(arr);
    print_array(arr);

    hConsoleMutex = CreateMutex(NULL, FALSE, NULL);

    thread workers[NTHREADS];

    for (size_t i = 0; i < NTHREADS; ++i) {
        if (i < NUM_PRODUCERS) {
            workers[i] = thread(producer_task, i + 1, arr);
        }
        else {
            workers[i] = thread(consumer_task, i + 1);
        }
    }

    for (size_t i = 0; i < NTHREADS; ++i) {
        workers[i].join();
    }

    cout << "\nFinal result: " << global_count << endl;

    CloseHandle(hConsoleMutex);
    cin.get();
    return 0;
}