/*Шаблоны классов
В следующих задачах нужно реализовать дружественные операции ввода/вывода двумя способами: как внешние функции-шаблоны и как 
«нешаблонные», определенные внутри класса. Во всех заданиях задействовать итератор как набор методов класса. В главной функции 
продемонстрировать не менее двух инстанцирований шаблона с разными аргументами и вызов всех методов.

9. Разработать шаблон числового «гибкого» массива, взяв за образец динамический растущий массив (см. листинг 5.3). 
Реализовать все арифметические операции и операции проверки на равенство и неравенство.
*/


#include <iostream>
#include "FlexibleArray.h"

using namespace std;

int main() {
    setlocale(LC_ALL, "RUS");
    // Создание массива целых чисел
    FlexibleArray<int> intArray;
    intArray.push_back(1);
    intArray.push_back(2);
    intArray.push_back(3);
    cout << "Целочисленный массив: " << intArray << endl;

    // Создание массива дробных чисел
    FlexibleArray<double> doubleArray;
    doubleArray.push_back(1.1);
    doubleArray.push_back(2.2);
    doubleArray.push_back(3.3);
    cout << "Массив дробных чисел: " << doubleArray << endl;

    // Сложение массивов
    FlexibleArray<int> combinedArray = intArray + intArray;
    cout << "Объединенный массив: " << combinedArray << endl;

    // Проверка на равенство
    bool areEqual = (intArray == combinedArray);
    cout << "intArray и combinedArray равны: " << (areEqual ? "Да" : "Нет") << endl;

    // Итерация по элементам
    cout << "Итерация по элементам intArray: ";
    for (auto& item : intArray) {
        cout << item << " ";
    }
    cout << endl;

    return 0;
}
