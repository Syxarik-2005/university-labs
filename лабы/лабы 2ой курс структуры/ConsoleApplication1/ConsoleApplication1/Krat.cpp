#include <iostream>
#include <string>
#include "Krat.h"
using namespace std;
int Solution(int m, int n)
{
    int k = 1; // Создаем переменную - степень
    long int l = 1; // Создаем число, которое будем проверять на нахождение в нем цифры
    while (true) // Создаем бесконечный цикл
    {
        l *= m; // Меняем степень на +1
        string s = to_string(l); // Преобразуем в строку
        if (s.find(to_string(n)) != string::npos)
            return k; // Если находим цифру в числе, то возвращаем степень
        k++; // Если не находим, то прибавляем степень
        if (k > 1000)
            return -1; // Если степень очень большая, то завершаем цикл, чтобы не уйти в бесконечность
    }

}
