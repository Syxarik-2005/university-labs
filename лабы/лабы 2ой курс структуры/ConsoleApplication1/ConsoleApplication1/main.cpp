#include <iostream>
#include "Krat.h"
using namespace std;
int main()
{
    int m, n;
    cin >> m >> n; // Вводим число и цифру
    if (n == 1)
    {
        cout << 0; // Если цифра равна 1, то выводим степень 0
        return 0;
    }
    if (m == 0)
    {
        cout << "No Solution"; // Если число равно нулю, то решений бесконечно много
        return -1;
    }
    int k = Solution(m, n); // Запускаем функцию, находящую степень
    if (k == -1)
        cout << "No Solution"; // Если возвращает -1, то решения нет
    else
        cout << k; // Если решение есть, то выводим степень
}
