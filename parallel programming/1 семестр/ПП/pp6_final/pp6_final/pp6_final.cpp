#include <iostream>
#include <Windows.h>
#include <thread>
#include <mutex>
#include <queue>
#include <condition_variable>
#include <string>
#include <sstream>

using namespace std;

const size_t NTHREADS{ 5 };
const size_t COUNT{ 110 };
const int CHUNK_SIZE = 10;
const long TOTAL_WORK = COUNT / CHUNK_SIZE;

volatile long volume_work_producer{ TOTAL_WORK };
volatile long volume_work_consumer{ TOTAL_WORK };
volatile long global_result{ 0 };

HANDLE hConsoleMutex; 
mutex mutex_cv;       
condition_variable cv;

struct DataChunk {
    int id;              
    int data[CHUNK_SIZE]; 
};

class ThreadSafeQueue
{
private:
    HANDLE hSemaphore;
    queue<DataChunk> queue;

public:
    ThreadSafeQueue() {
        hSemaphore = CreateSemaphore(NULL, 1, 1, NULL);
    }
    ~ThreadSafeQueue() {
        CloseHandle(hSemaphore);
    }

    void push(const DataChunk& chunk) {
        WaitForSingleObject(hSemaphore, INFINITE);
        queue.push(chunk);
        ReleaseSemaphore(hSemaphore, 1, NULL);
    }

    bool try_pop(DataChunk& out) {
        bool result{ false };
        WaitForSingleObject(hSemaphore, INFINITE);
        if (!queue.empty()) {
            out = queue.front();
            queue.pop();
            result = true;
        }
        ReleaseSemaphore(hSemaphore, 1, NULL);
        return result;
    }

    bool empty_unsafe() {
        return queue.empty();
    }
};

ThreadSafeQueue TSQ;


string format_chunk_preview(const int* local_arr) {
    stringstream ss;
    ss << "{";
    for (size_t i = 0; i < 3; ++i) {
        ss << local_arr[i] << (i < 2 ? ", " : "");
    }
    ss << ", ...}";
    return ss.str();
}

void copy_chunk(int task_index, int* source_arr, DataChunk& out_chunk) {
    out_chunk.id = task_index;

    size_t current_start_idx = task_index * CHUNK_SIZE;

    for (int i = 0; i < CHUNK_SIZE; ++i) {
        if (current_start_idx + i < COUNT)
            out_chunk.data[i] = source_arr[current_start_idx + i];
        else
            out_chunk.data[i] = 0; 
    }
}

void task_produser(int ID, int* source_arr)
{
    long old_val;
    while ((old_val = InterlockedExchangeAdd(&volume_work_producer, -1)) > 0)
    {
        int task_index = TOTAL_WORK - old_val;

        DataChunk chunk;
        copy_chunk(task_index, source_arr, chunk);


        this_thread::sleep_for(chrono::milliseconds(10));

        WaitForSingleObject(hConsoleMutex, INFINITE);
        cout << "P" << ID << " -> Chunk #" << chunk.id << " "
            << format_chunk_preview(chunk.data) << endl;
        ReleaseMutex(hConsoleMutex);

        TSQ.push(chunk);

        cv.notify_all();
    }
}

void task_consumer(int ID)
{
    while (InterlockedExchangeAdd(&volume_work_consumer, -1) > 0)
    {
        DataChunk arr;

        {
            unique_lock<mutex> guard(mutex_cv);
            cv.wait(guard, []() { return !TSQ.empty_unsafe() || volume_work_producer <= 0; });
        }

        if (TSQ.try_pop(arr))
        {
            WaitForSingleObject(hConsoleMutex, INFINITE);
            cout << "  C" << ID << " <- Chunk #" << arr.id << " "
                << format_chunk_preview(arr.data) << endl;
            ReleaseMutex(hConsoleMutex);

            long local_count = 0;
            for (int i = 1; i < CHUNK_SIZE - 1; ++i) {
                if (arr.data[i - 1] == arr.data[i + 1]) {
                    local_count++;
                }
            }

            if (local_count > 0) {
                InterlockedExchangeAdd(&global_result, local_count);
            }

            this_thread::sleep_for(chrono::milliseconds(20));
        }
        else
        {
            InterlockedExchangeAdd(&volume_work_consumer, 1);
        }
    }
}

void init_array(int* arr) {
    for (size_t i = 0; i < COUNT; ++i) arr[i] = rand() % 20;
}

void print_array(int* arr) {
    cout << "Generated array:\n";
    for (size_t i = 0; i < COUNT; ++i) {
        cout << arr[i] << " ";
    }
    cout << "\n\n";
}

int main()
{
    setlocale(LC_ALL, "Russian");
    srand(GetTickCount());

    int main_arr[COUNT]{};
    init_array(main_arr);
    print_array(main_arr);

    hConsoleMutex = CreateMutex(NULL, FALSE, NULL);

    thread worker[5];
    for (size_t i{}; i < 5; ++i) {
        if (i < 2) {
            worker[i] = thread(task_produser, i + 1, main_arr);
        }
        else {
            worker[i] = thread(task_consumer, i + 1);
        }
    }

    for (size_t i{}; i < 5; ++i) {
        worker[i].join();
    }

    cout << "\nFinal result: " << global_result << endl;

    CloseHandle(hConsoleMutex);

    cin.get();
    return 0;
}























































































































/*

#include <iostream>
#include <Windows.h>
#include <thread>
#include <mutex>
#include <queue>
#include <condition_variable>
#include <string>
#include <sstream>

using namespace std;

const size_t NTHREADS{ 5 };
const size_t COUNT{ 110 };
const int CHUNK_SIZE = 10;
const long TOTAL_WORK = COUNT / CHUNK_SIZE; // 11 задач

volatile long volume_work_producer{ TOTAL_WORK };
volatile long volume_work_consumer{ TOTAL_WORK };
volatile long global_result{ 0 };

HANDLE hConsoleMutex;

mutex mutex_cv;
condition_variable cv;

struct DataChunk {
    int id;
    int data[CHUNK_SIZE];
    size_t start_idx;
    size_t end_idx;
};

class ThreadSafeQueue
{
private:
    HANDLE hSemaphore;
    queue<DataChunk> queue;

public:
    ThreadSafeQueue() {
        hSemaphore = CreateSemaphore(NULL, 1, 1, NULL);
    }
    ~ThreadSafeQueue() {
        CloseHandle(hSemaphore);
    }

    void push(const DataChunk& chunk) {
        WaitForSingleObject(hSemaphore, INFINITE);
        queue.push(chunk);
        ReleaseSemaphore(hSemaphore, 1, NULL);
    }

    bool try_pop(DataChunk& out) {
        bool result{ false };
        WaitForSingleObject(hSemaphore, INFINITE);
        if (!queue.empty()) {
            out = queue.front();
            queue.pop();
            result = true;
        }
        ReleaseSemaphore(hSemaphore, 1, NULL);
        return result;
    }

    bool empty_unsafe() {
        //WaitForSingleObject(hSemaphore, INFINITE);
        bool is_empty = queue.empty();
        //ReleaseSemaphore(hSemaphore, 1, NULL);
        return is_empty;
    }
};

ThreadSafeQueue TSQ;

string format_chunk_preview(const int* local_arr) {
    stringstream ss;
    ss << "{";
    for (size_t i = 0; i < 3; ++i) {
        ss << local_arr[i] << (i < 2 ? ", " : "");
    }
    ss << ", ...}";
    return ss.str();
}

void copy_chunk(int task_index, int* source_arr, DataChunk& out_chunk) {
    out_chunk.id = task_index;
    out_chunk.start_idx = task_index * CHUNK_SIZE;
    out_chunk.end_idx = min((size_t)(task_index + 1) * CHUNK_SIZE, COUNT);

    for (int i = 0; i < CHUNK_SIZE; ++i) {
        if (out_chunk.start_idx + i < COUNT)
            out_chunk.data[i] = source_arr[out_chunk.start_idx + i];
        else
            out_chunk.data[i] = 0;
    }
}

void task_produser(int ID, int* source_arr)
{
    long old_val;
    while ((old_val = InterlockedExchangeAdd(&volume_work_producer, -1)) > 0)
    {
        int task_index = TOTAL_WORK - old_val;

        DataChunk chunk;
        copy_chunk(task_index, source_arr, chunk);

        this_thread::sleep_for(chrono::milliseconds(10));

        WaitForSingleObject(hConsoleMutex, INFINITE);
        cout << "P" << ID << " -> [" << chunk.start_idx << "," << chunk.end_idx << ") "
            << format_chunk_preview(chunk.data) << endl;
        ReleaseMutex(hConsoleMutex);

        TSQ.push(chunk);

        cv.notify_all();
    }
    
}

void task_consumer(int ID)
{
    while (InterlockedExchangeAdd(&volume_work_consumer, -1) > 0)
    {
        DataChunk arr;

        {
            unique_lock<mutex> guard(mutex_cv);
            cv.wait(guard, []() { return !TSQ.empty_unsafe() || volume_work_producer <= 0; });
        }

        if (TSQ.try_pop(arr))
        {
            WaitForSingleObject(hConsoleMutex, INFINITE);
            cout << "  C" << ID << " <- [" << arr.start_idx << "," << arr.end_idx << ") "
                << format_chunk_preview(arr.data) << endl;
            ReleaseMutex(hConsoleMutex);

            long local_count = 0;
            for (int i = 1; i < CHUNK_SIZE - 1; ++i) {
                if (arr.data[i - 1] == arr.data[i + 1]) {
                    local_count++;
                }
            }

            if (local_count > 0) {
                InterlockedExchangeAdd(&global_result, local_count);
            }

            this_thread::sleep_for(chrono::milliseconds(20));
        }
        else
        {
            InterlockedExchangeAdd(&volume_work_consumer, 1);
        }
    }
}

void init_array(int* arr) {
    for (size_t i = 0; i < COUNT; ++i) arr[i] = rand() % 20;
}

void print_array(int* arr) {
    cout << "Generated array:\n";
    for (size_t i = 0; i < COUNT; ++i) {
        cout << arr[i] << " ";
    }
    cout << "\n\n";

}

int main()
{
    srand(GetTickCount());

    int main_arr[COUNT]{};
    init_array(main_arr);
    print_array(main_arr);

    hConsoleMutex = CreateMutex(NULL, FALSE, NULL);

    thread worker[5];
    for (size_t i{}; i < 5; ++i) {
        if (i < 2) {
            // ID будут 1 и 2
            worker[i] = thread(task_produser, i + 1, main_arr);
        }
        else {
            // ID будут 3, 4, 5
            worker[i] = thread(task_consumer, i + 1);
        }
    }

    for (size_t i{}; i < 5; ++i) {
        worker[i].join();
    }

    cout << "\nFinal result: " << global_result << endl;

    CloseHandle(hConsoleMutex);

    cin.get();
    return 0;
}

*/