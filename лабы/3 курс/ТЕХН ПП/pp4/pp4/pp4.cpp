#include <iostream>
#include "mpi.h"
#include <ctime>
#include <cstdlib>
#include <algorithm>
using namespace std;

const int COUNT = 110;

int count_nonparallel(int* arr) {
    int count = 0;
    for (int i = 1; i < COUNT - 1; ++i) {
        if (arr[i - 1] == arr[i + 1]) {
            count++;
        }
    }
    return count;
}

void init_array(int* arr) {
    for (int i = 0; i < COUNT; ++i) {
        arr[i] = rand() % 20;
    }
}

int main(int argc, char* argv[])
{
    int arr[COUNT]{};
    int global_count = 0;
    int local_count = 0;

    int proc_num = 0, rank = 0;
    int root = 0;

    MPI_Init(&argc, &argv);
    MPI_Comm_size(MPI_COMM_WORLD, &proc_num);
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);

    if (rank == root) {
        srand(time(0));
        init_array(arr);
        cout << "Non-paralle\n";
        cout << "Result: " << count_nonparallel(arr) << "\n\n";
        cout << "MPI parallel (collective)\n";
    }

    MPI_Bcast(arr, COUNT, MPI_INT, root, MPI_COMM_WORLD);

    int chunk = COUNT / proc_num;
    int left = chunk * rank;
    int right = (rank == proc_num - 1) ? COUNT : chunk * (rank + 1);

    int start_idx = max(1, left);
    int end_idx = min(COUNT - 1, right);

    for (int i = start_idx; i < end_idx; ++i) {
        if (arr[i - 1] == arr[i + 1]) {
            local_count++;
        }
    }

    cout << "Process " << rank << " found " << local_count << " elements\n";

    MPI_Reduce(&local_count, &global_count, 1, MPI_INT, MPI_SUM, root, MPI_COMM_WORLD);

    if (rank == root) {
        cout << "\nFinal MPI result: " << global_count << "\n";
    }
    MPI_Finalize();
}

