#include <iostream>
#include <thread>
#include <queue>     
#include <atomic>     
#include <Windows.h>  
//#include <mutex> 
using namespace std;

const size_t COUNT = 110;
const size_t NTHREADS = 4;
const size_t CHUNK_SIZE = 10;

using Task = pair<size_t, size_t>;

class ThreadSafeQueue {
private:
    queue<Task> q;
    HANDLE hSemaphore; // "Замок" для защиты очереди

public:

    ThreadSafeQueue() {
        hSemaphore = CreateSemaphore(NULL, 1, 1, NULL);
    }

    ~ThreadSafeQueue() {
        CloseHandle(hSemaphore);
    }

    bool try_pop(Task& out) {
        
        WaitForSingleObject(hSemaphore, INFINITE);

        bool was_popped = false;
        if (!q.empty()) {
            out = q.front();
            q.pop();
            was_popped = true;
        }
        
        ReleaseSemaphore(hSemaphore, 1, NULL);

        return was_popped;
    }

    void push(const Task& task) {
        WaitForSingleObject(hSemaphore, INFINITE); 
        q.push(task);
        ReleaseSemaphore(hSemaphore, 1, NULL); 
    }
};

// --- Глобальные разделяемые ресурсы ---
ThreadSafeQueue tasks_queue;
atomic<int> global_count(0);
//mutex cout_mutex;

void worker_task(int* arr) {
    Task current_task;
    while (tasks_queue.try_pop(current_task)) {

        int local_count = 0;
        size_t left = current_task.first;
        size_t right = current_task.second;
        //lock_guard<mutex> lock(cout_mutex); // Захватываем замок для cout
        //cout << "Thread ID: " << this_thread::get_id()
        //    << " is processing chunk [" << left << ", " << right << ")\n";
        for (size_t i = left; i < right; ++i) {
            if (arr[i - 1] == arr[i + 1]) {
                local_count++;
            }
        }

        if (local_count > 0) {
            global_count += local_count; // Атомарное сложение
        }
    }
}

int count_parallel(int* arr) {
    global_count.store(0);
    Task dummy;
    while (tasks_queue.try_pop(dummy)); 

    for (size_t i = 0; i < COUNT; i += CHUNK_SIZE) {
        tasks_queue.push({ i, min(i + CHUNK_SIZE, COUNT) });
    }

    thread threads[NTHREADS - 1]{};
    for (size_t i = 0; i < NTHREADS - 1; ++i) {
        threads[i] = thread(worker_task, arr);
    }
    worker_task(arr);

    for (size_t i = 0; i < NTHREADS - 1; ++i) {
        threads[i].join();
    }

    return global_count.load();
}

int count_nonparallel(int* arr) {
    int count = 0;
    for (size_t i = 1; i < COUNT - 1; ++i) {
        if (arr[i - 1] == arr[i + 1]) count++;
    }
    return count;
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
    int arr[COUNT]{};
    srand(time(0));
    init_array(arr);
    print_array(arr);

    cout << "--- Non-parallel ---\n";
    int non_parallel_result = count_nonparallel(arr);
    cout << "Result: " << non_parallel_result << "\n\n";

    cout << "--- Parallel (Task Pool with Semaphore) ---\n";
    int parallel_result = count_parallel(arr);
    cout << "Aggregated result: " << parallel_result << "\n\n";

    cout << "================================\n";
    cout << "Final comparison:\n";
    cout << "Non-parallel result = " << non_parallel_result << '\n';
    cout << "Parallel result     = " << parallel_result << '\n';
    cout << "================================\n";

    cin.get();
    return 0;
}
