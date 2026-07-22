#include <iostream>
#include <omp.h>
#include <ctime>
#include <cstdlib>

using namespace std;

const size_t COUNT = 110;
const int NTHREADS = 4;

#define VERSION 2

#if VERSION == 1

int count_parallel_omp2(int* arr) {
    omp_set_num_threads(NTHREADS);
    int global_count = 0;

    omp_lock_t lock;
    omp_init_lock(&lock);

#pragma omp parallel
    {
        int local_count = 0;

#pragma omp for
        for (int i = 1; i < COUNT - 1; ++i) {
            if (arr[i - 1] == arr[i + 1]) {
                local_count++;
            }
        }
        if (local_count > 0) {
            omp_set_lock(&lock);
            global_count += local_count;
            omp_unset_lock(&lock);
        }
    } // неявный барьер, все ждут

    omp_destroy_lock(&lock);

    return global_count;
}

#elif VERSION == 2

int count_parallel_omp2(int* arr) {
    omp_set_num_threads(NTHREADS);
    int global_count = 0;
#pragma omp parallel reduction(+:global_count)
    {
        int local_count = 0;
#pragma omp for
        for (int i = 1; i < COUNT - 1; ++i) {
            if (arr[i - 1] == arr[i + 1]) {
                local_count++;
            }
        }
        global_count += local_count;
    }
    return global_count++;
}
#endif

int count_nonparallel(int* arr) {
    int count = 0;
    for (int i = 0; i < COUNT - 1; ++i) {
        if (arr[i - 1] == arr[i + 1]) count++;
    }
    return count;
}

void init_array(int* arr) {
    for (int i = 0; i < COUNT; ++i) {
        arr[i] = rand() % 20;
    }
}

void print_array(int* arr) {
    cout << "Generated array:\n";
    for (int i = 0; i < COUNT; ++i) {
        cout << arr[i] << " ";
    }
    cout << "\n\n";
}

int main()
{
    setlocale(LC_ALL, "rus");
    srand(time(0));

    int arr[COUNT]{};
    init_array(arr);
    print_array(arr);

    int non_parallel_result = count_nonparallel(arr);
    int parallel_result = count_parallel_omp2(arr);

    cout << "Version: " << VERSION << "\n";
    cout << "non-parallel result = " << non_parallel_result << "\n";
    cout << "parallel result = " << parallel_result << "\n";

}

