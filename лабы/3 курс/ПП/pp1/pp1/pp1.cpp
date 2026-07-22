#include <iostream>
#include <Windows.h>
#include <process.h> // Для _beginthreadex, _endthreadex
using namespace std;

const size_t COUNT = 110;
const size_t NTHREADS = 4;

struct INFORM {
    int* arr;
    size_t left, right;
    int count{};
};

WORD mainid;

int count_nonparallel(int* arr) {
    int count{};
    for (size_t i = 1; i < COUNT - 1; ++i) {
        if (arr[i - 1] == arr[i + 1]) {
            count++;
        }
    }
    return count;
}

unsigned __stdcall count_neighbors_thread_func(void* arg) {
    INFORM* inform = (INFORM*)arg;
    inform->count = 0;
    for (size_t i = inform->left; i < inform->right; ++i) {
        if (i > 0 && i < COUNT - 1) {
            if (inform->arr[i - 1] == inform->arr[i + 1]) {
                inform->count++;
            }
        }
    }
    cout << "Thread ID from WinAPI: " << ::GetCurrentThreadId()
        << " | processes range [" << inform->left << ", " << inform->right << ")"
        << " | and found " << inform->count << " elements.\n";
    if (::GetCurrentThreadId() != mainid) // проверка, что это не главный поток (идентификатор главного потока совпадает с идентификатором самого процесса)
    {
        _endthreadex(0);
    }
    return 0;
}

int count_parallel(int* arr) {
    HANDLE threads[NTHREADS - 1]{};
    INFORM informs[NTHREADS];
    size_t chunk = COUNT / NTHREADS;

    for (size_t i = 0; i < NTHREADS; ++i)
    {
        informs[i].arr = arr;
        informs[i].left = chunk * i;
        informs[i].count = 0;   
        informs[i].right = (i == NTHREADS - 1) ? COUNT : chunk * (i + 1);
    }
    for (size_t i = 0; i < NTHREADS - 1; ++i)
    {
        threads[i] = (HANDLE)_beginthreadex(nullptr, 0, &count_neighbors_thread_func, &informs[i], 0, nullptr);
    }
    count_neighbors_thread_func((void*)&informs[NTHREADS - 1]);
    WaitForMultipleObjects(NTHREADS - 1, threads, true, INFINITE);
    int global_count = 0;
    for (int i = 0; i < NTHREADS; ++i) {
        global_count += informs[i].count;
    }
    for (int i = 0; i < NTHREADS - 1; ++i) {
        CloseHandle(threads[i]);
    }
    return global_count;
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
    cout << "\n";
}

int main()
{
    mainid=::GetCurrentThreadId();
    int arr[COUNT]{};
    srand(time(0));
    init_array(arr);
    print_array(arr);
    cout << "--- Non-parallel ---\n";
    int non_parallel_result = count_nonparallel(arr);
    cout << "Result: " << non_parallel_result << "\n";

    cout << "--- Parallel ---\n";
    cout << "Master ThreadID: " << GetCurrentThreadId() << "\n";
    int parallel_result = count_parallel(arr);
    cout << "Aggregated result: " << parallel_result << "\n";
   /* cout << "================================\n";
    cout << "Final comparison:\n";
    cout << "Non-parallel result = " << non_parallel_result << '\n';
    cout << "Parallel result     = " << parallel_result << '\n';
    cout << "================================\n";*/
    return 0;
}
