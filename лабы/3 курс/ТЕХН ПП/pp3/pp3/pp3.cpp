#include <iostream>
#include <mpi.h>
#include <ctime>
#include <cstdlib>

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
    MPI_Init(&argc, &argv);

    int proc_num, rank;
    int root = 0;
    int tag = 0;
    MPI_Status status;

    MPI_Comm_size(MPI_COMM_WORLD, &proc_num);
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);

    int arr[COUNT]{};
    int global_count = 0;
    int local_count = 0;

    if (rank == root) {
        srand(time(0));
        init_array(arr);

        cout << "Non-parallel result \n";
        cout << "Result: " << count_nonparallel(arr) << "\n\n";
        cout << "MPI Parallel \n";

        for (int i = 1; i < proc_num; ++i) {
            MPI_Send(arr, COUNT, MPI_INT, i, tag, MPI_COMM_WORLD);
        }
    }
    else {
        MPI_Recv(arr, COUNT, MPI_INT, root, tag, MPI_COMM_WORLD, &status);
    }

    int chunk = COUNT / proc_num;
    int left = chunk * rank;
    int right = (rank == proc_num - 1) ? COUNT : chunk * (rank + 1);

    int start_idx = (left == 0) ? 1 : left;
    int end_idx = (right == COUNT) ? COUNT - 1 : right;

    for (int i = start_idx; i < end_idx; ++i) {
        if (arr[i - 1] == arr[i + 1]) {
            local_count++;
        }
    }

    cout << "Process " << rank << " checked range[" << left << ", " << right << ") and found " << local_count << " elements\n";

    if (rank == root) {
        global_count = local_count;

        for (int i = 1; i < proc_num; ++i) {
            int received_count = 0;
            MPI_Recv(&received_count, 1, MPI_INT, MPI_ANY_SOURCE, tag, MPI_COMM_WORLD, &status);
            global_count += received_count;
        }
    }
    else {
        MPI_Send(&local_count, 1, MPI_INT, root, tag, MPI_COMM_WORLD);
    }

    if (rank == root) {
        cout << "\nFinal aggregated result: " << global_count << "\n";
    }
    MPI_Finalize();
}

