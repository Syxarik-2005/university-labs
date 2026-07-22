#include <iostream>
#include <omp.h>   
#include <ctime>
#include <cstdlib>

using namespace std;

const size_t COUNT = 110;
const int NTHREADS = 4; 

int count_nonparallel(int* arr) {
    int count = 0;
    for (int i = 1; i < COUNT - 1; ++i) {
        if (arr[i - 1] == arr[i + 1]) {
            count++;
        }
    }
    return count;
}

int count_parallel(int* arr) {
    omp_set_num_threads(NTHREADS);

    int global_count = 0;
    int results[NTHREADS]{};

#pragma omp parallel
    {
        int local_count = 0;

#pragma omp for
        for (int i = 1; i < COUNT - 1; ++i) {
            if (arr[i - 1] == arr[i + 1]) {
                local_count++;
            }
        }
        int thread_num = omp_get_thread_num();

#pragma omp critical
        {
            cout << "Thread ID: " << thread_num << " found " << local_count << " elements.\n";
        }

        results[thread_num] = local_count;

    } // JOIN - здесь дочерние потоки завершаются, остается только Мастер-поток (0)

    // Мастер-поток собирает результаты
    for (int i = 0; i < NTHREADS; ++i) {
        global_count += results[i];
    }

    return global_count;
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

int main() {
    setlocale(LC_ALL, "Russian");
    srand(time(0));

    int arr[COUNT]{};
    init_array(arr);
    print_array(arr);

    cout << "--- Non-parallel execution ---\n";
    int non_parallel_result = count_nonparallel(arr);
    cout << "Result: " << non_parallel_result << "\n\n";

    cout << "--- OpenMP Parallel execution ---\n";
    int parallel_result = count_parallel(arr);
    cout << "Aggregated result: " << parallel_result << "\n\n";

    cout << "================================\n";
    cout << "Final comparison:\n";
    cout << "Non-parallel result = " << non_parallel_result << '\n';
    cout << "Parallel result     = " << parallel_result << '\n';
    cout << "================================\n";

    cin.get();
}










































//#include <iostream>
//#include <omp.h>
//
//int main()
//{
//    std::cout << "Max threads = " << omp_get_max_threads() << '\n';
//
//#pragma omp parallel
//    {
//#pragma omp single
//        std::cout << "active threads = " << omp_get_num_threads() << '\n';
//        std::cout << "thread number " << omp_get_thread_num() << '\n';
//    }
//
//}