#include <iostream>
#include <Windows.h>
#include <process.h>
#include <vector>
#include <cstdlib>
#include <ctime>
using namespace std;

DWORD masterThread;

struct ThreadParam
{
    int L, R;
    vector<vector<int>>* matrix;
    vector<int>* results;
    int startRow, rows;
};

unsigned __stdcall ThreadFunc(void* param)
{
    ThreadParam* p = (ThreadParam*)(param);

    for (int i = 0; i < p->rows; i++)
    {
        int rowIndex = p->startRow + i;
        int cnt = 0;
        for (int v : (*(p->matrix))[rowIndex])
        {
            if (v >= p->L && v <= p->R)
                ++cnt;
        }
        (*(p->results))[rowIndex] = cnt;
    }
    
    if (GetCurrentThreadId() != masterThread) _endthreadex(0);
    return 0;
}

int main()
{
    masterThread = GetCurrentThreadId();
    setlocale(LC_ALL, "ru");
    srand((unsigned)time(0));

    int M, N, L, R;
    cout << "Введите количество строк: ";
    cin >> M;
    cout << "Введите количество столбцов: ";
    cin >> N;

    vector<vector<int>> matrix(M, vector<int>(N));
    cout << "Матрица:" << endl;
    for (int i = 0; i < M; i++)
    {
        for (int j = 0; j < N; j++)
        {
            matrix[i][j] = rand() % 100;
            cout << matrix[i][j] << "\t";
        }
        cout << endl;
    }

    cout << "Введите диапазон [a, b]: ";
    cin >> L >> R;

    vector<int> results(M, 0);

    const int NUM_THREADS = 4;
    HANDLE threads[NUM_THREADS - 1];
    ThreadParam infos[NUM_THREADS];

    int chunk = M / NUM_THREADS;
    int remains = M % NUM_THREADS;

    int currentRow = 0;
    for (int t = 0; t < NUM_THREADS; t++)
    {
        int rowsForThread = chunk;
        if (t == NUM_THREADS - 1)
            rowsForThread += remains;

        infos[t] = { L, R, &matrix, &results, currentRow, rowsForThread };

        if (t < NUM_THREADS - 1)
        {
            threads[t] = (HANDLE)_beginthreadex(nullptr, 0, ThreadFunc, &infos[t], 0, nullptr);

        }
        else
        {
            ThreadFunc(&infos[t]);
        }

        currentRow += rowsForThread;
    }

    WaitForMultipleObjects(NUM_THREADS - 1, threads, TRUE, INFINITE);

    for (int t = 0; t < NUM_THREADS - 1; t++)
        CloseHandle(threads[t]);

    int total = 0;
    for (int i = 0; i < M; i++)
        total += results[i];

    cout << "Количество чисел в диапазоне [" << L << ", " << R << "]: " << total << endl;

    return 0;
}
