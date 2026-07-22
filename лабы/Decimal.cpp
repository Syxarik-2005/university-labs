#include "Decimal.h"

// Конструктор без параметров
Decimal::Decimal() : Integer() {}

// Конструктор с параметрами
Decimal::Decimal(const int* digits, int size) : Integer(digits, size) {}

//Сложение
Decimal* Decimal::add(const Integer& other) const {
   const int* otherDigits = other.getDigits();
    int otherSize = other.getSize();
    int maxSize = max(*size, otherSize);
    int* resultDigits = new int[maxSize];
    int carry = 0;

    for (int i = 0; i < maxSize; ++i) {
        int digit1 = i < *size ? digits[*size - 1 - i] : 0;
        int digit2 = i < otherSize ? otherDigits[otherSize - 1 - i] : 0;
        int sum = digit1 + digit2 + carry;
        resultDigits[maxSize - 1 - i] = sum % 10;
        carry = sum / 10;
    }

    return new Decimal(resultDigits, maxSize);
}

//Вычитание
Decimal* Decimal::subtract(const Integer& other) const {
   const int* otherDigits = other.getDigits();
    int otherSize = other.getSize();
    int* resultDigits = new int[*size];
    int borrow = 0;

    for (int i = *size - 1; i >= 0; --i) {
        int digit1 = digits[i];
        int digit2 = i < otherSize ? otherDigits[otherSize - 1 - (*size - 1 - i)] : 0;
        int diff = digit1 - digit2 - borrow;
        if (diff < 0) {
            diff += 10;
            borrow = 1;
        }
        else {
            borrow = 0;
        }
        resultDigits[i] = diff;
    }

    return new Decimal(resultDigits, *size);
}

//Умножение
Decimal* Decimal::multiply(const Integer& other) const {
    const int* otherDigits = other.getDigits();
    int otherSize = other.getSize();
    int* resultDigits = new int[*size + otherSize] {0};

    for (int i = *size - 1; i >= 0; --i) {
        for (int j = otherSize - 1; j >= 0; --j) {
            int product = digits[i] * otherDigits[j];
            int tempSum = resultDigits[i + j + 1] + product;
            resultDigits[i + j + 1] = tempSum % 10;
            resultDigits[i + j] += tempSum / 10;
        }
    }

    return new Decimal(resultDigits, *size + otherSize);
}

//Деление
Decimal* Decimal::divide(const Integer& other) const {
    const int* divisorDigits = other.getDigits();
    int divisorSize = other.getSize();

    // Проверка на деление на 0 
    bool isZero = true;
    for (int i = 0; i < divisorSize; ++i) {
        if (divisorDigits[i] != 0) {
            isZero = false;
            break;
        }
    }
    if (isZero) {
        int errorValue = -1;
        return new Decimal(&errorValue, 1);
    }

    // Динамическое создание массива для результата
    int* resultDigits = new int[*size] {0};
    int* remainderDigits = new int[*size] {0};

    // Копируем делимое в остаток
    for (int i = 0; i < *size; ++i) {
        remainderDigits[i] = digits[i];
    }

    int resultIndex = 0;
    for (int i = 0; i < *size; ++i) {
        int currentRemainder = remainderDigits[i];
        if (currentRemainder >= divisorDigits[0]) {
            resultDigits[resultIndex++] = currentRemainder / divisorDigits[0];
            remainderDigits[i] = currentRemainder % divisorDigits[0];
        }
        else {
            resultDigits[resultIndex++] = 0;
        }
    }
    delete[] remainderDigits;
    return new Decimal(resultDigits, resultIndex);
}

// Реализация печати числа
void Decimal::print(ostream& os) const {
    for (int i = 0; i < *size; ++i) {
        os << digits[i];
    }
}