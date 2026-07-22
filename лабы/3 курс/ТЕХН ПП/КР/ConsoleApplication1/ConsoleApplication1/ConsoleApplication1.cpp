// ФИО:Белявцев Сергей Алексеевич, курс: 3, группа: 7
#include <iostream>
#include <fstream>
#include <vector>
#include <cmath>
#include <omp.h>

using namespace std;

int main() {
    setlocale(LC_ALL, "Russian");

    ifstream file("data.txt");
    if (!file.is_open()) {
        cout << "Ошибка: не удалось открыть файл data.txt" << endl;
        return 1;
    }

    int n;
    if (!(file >> n)) return 0;

    vector<int> arr(n);
    for (int i = 0; i < n; ++i) {
        file >> arr[i];
    }
    file.close();

    int global_count = 0;
    int global_max_sum = -2000000000; // -INT_MAX вроде вы ругались

#pragma omp parallel
    {
        int local_count = 0;
        int local_max_sum = -2000000000;

#pragma omp for
        for (int i = 0; i < n - 1; ++i) {
            int sum = arr[i] + arr[i + 1];
            int prod = arr[i] * arr[i + 1];

            if (sum % 3 == 0 && sum % 6 != 0 && abs(prod) % 10 == 8) {
                local_count++;

                if (sum > local_max_sum) {
                    local_max_sum = sum;
                }
            }
        }

#pragma omp critical
        {
            global_count += local_count;
            if (local_count > 0 && local_max_sum > global_max_sum) {
                global_max_sum = local_max_sum;
            }
        }
    }

    cout << "Количество подходящих пар: " << global_count << endl;
    if (global_count > 0) {
        cout << "Максимальная сумма: " << global_max_sum << endl;
    }

}
// Ответ: 140 17031