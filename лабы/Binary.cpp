#include "Binary.h"

// Конструктор без параметров
Binary::Binary() : Integer() {}

// Реализация конструктора с параметрами
Binary::Binary(const int* digits, int size) : Integer(digits, size) {}

//Сложение
Binary* Binary::add(const Integer& other) const {
    const int* otherDigits = other.getDigits();
    int otherSize = other.getSize();
    int maxSize = max(*size, otherSize);
    int* resultDigits = new int[maxSize];
    int carry = 0;

    for (int i = 0; i < maxSize; ++i) {
        int digit1 = i < *size ? digits[*size - 1 - i] : 0;
        int digit2 = i < otherSize ? otherDigits[otherSize - 1 - i] : 0;
        int sum = digit1 + digit2 + carry;
        resultDigits[maxSize - 1 - i] = sum % 2;
        carry = sum / 2;
    }

    return new Binary(resultDigits, maxSize);
}

//Вычитание 
Binary* Binary::subtract(const Integer& other) const {
    const int* otherDigits = other.getDigits();
    int otherSize = other.getSize();
    int* resultDigits = new int[*size];
    int borrow = 0;

    for (int i = *size - 1; i >= 0; --i) {
        int digit1 = digits[i];
        int digit2 = i < otherSize ? otherDigits[otherSize - 1 - (*size - 1 - i)] : 0;
        int diff = digit1 - digit2 - borrow;
        if (diff < 0) {
            diff += 2;
            borrow = 1;
        }
        else {
            borrow = 0;
        }
        resultDigits[i] = diff;
    }

    return new Binary(resultDigits, *size);
}

//Умножение 
Binary* Binary::multiply(const Integer& other) const {
    const int* otherDigits = other.getDigits();
    int otherSize = other.getSize();
    int* resultDigits = new int[*size + otherSize]{ 0 };

    for (int i = *size - 1; i >= 0; --i) {
        for (int j = otherSize - 1; j >= 0; --j) {
            int product = digits[i] * otherDigits[j];
            int tempSum = resultDigits[i + j + 1] + product;
            resultDigits[i + j + 1] = tempSum % 2;
            resultDigits[i + j] += tempSum / 2;
        }
    }

    return new Binary(resultDigits, *size + otherSize);
}

//Деление 
Binary* Binary::divide(const Integer& other) const {
    const int* divisorDigits = other.getDigits();
    int divisorSize = other.getSize();

    // Проверка на деление на ноль
    bool isZero = true;
    for (int i = 0; i < divisorSize; ++i) {
        if (divisorDigits[i] != 0) {
            isZero = false;
            break;
        }
    }
    if (isZero) {
        int errorValue = -1;
        return new Binary(&errorValue, 1); // Возвращаем массив с единственным элементом -1
    }

    // Динамическое создание массива для результата
    int* resultDigits = new int[*size]{ 0 };
    int* remainderDigits = new int[*size]{ 0 };

    // Копируем делимое в остаток
    for (int i = 0; i < *size; ++i) {
        remainderDigits[i] = digits[i];
    }

    int resultIndex = 0;

    // Основной цикл деления
    for (int i = 0; i <= *size - divisorSize; ++i) {
        // Проверяем, делится ли остаток на делитель
        bool divisible = true;
        for (int j = 0; j < divisorSize; ++j) {
            // Проверяем, чтобы не выходить за границы массива
            if (i + j >= *size || remainderDigits[i + j] < divisorDigits[j]) {
                divisible = false;
                break;
            }
        }

        if (divisible) {
            resultDigits[resultIndex++] = 1; // Частное в текущей позиции
            for (int j = 0; j < divisorSize; ++j) {
                remainderDigits[i + j] -= divisorDigits[j];
                if (remainderDigits[i + j] < 0) {
                    remainderDigits[i + j] += 2; // Для двоичного представления
                    if (i + j - 1 >= 0) {
                        remainderDigits[i + j - 1] -= 1; // Уменьшаем предыдущий разряд
                    }
                }
            }
        }
        else {
            // Если не делится, записываем 0 в результат
            resultDigits[resultIndex++] = 0;
        }
    }
    Binary* quotientBinary = new Binary(resultDigits, resultIndex);
    delete[] remainderDigits;
    return quotientBinary;
}



// Реализация печати числа
void Binary::print(ostream& os) const {
    for (int i = 0; i < *size; ++i) {
        os << digits[i]; 
    }
}