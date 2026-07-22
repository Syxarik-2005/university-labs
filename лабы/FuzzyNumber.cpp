#include "FuzzyNumber.h"
#define EPS 1e-9

// Конструктор
FuzzyNumber::FuzzyNumber(double e1_val, double x_val, double e2_val) {
    e1 = new double(e1_val);
    x = new double(x_val);
    e2 = new double(e2_val);
}

// Конструктор копирования
FuzzyNumber::FuzzyNumber(const FuzzyNumber& other) {
    e1 = new double(*(other.e1));
    x = new double(*(other.x));
    e2 = new double(*(other.e2));
}

// Деструктор
FuzzyNumber::~FuzzyNumber() {
    delete e1;
    delete x;
    delete e2;
}

// Оператор присваивания
FuzzyNumber& FuzzyNumber::operator=(const FuzzyNumber& other) {
    if (this == &other) return *this; // Проверка на самоприсваивание

    *e1 = *(other.e1);
    *x = *(other.x);
    *e2 = *(other.e2);

    return *this;
}

// Арифметические операции
FuzzyNumber FuzzyNumber::operator+(const FuzzyNumber& other) const {
    return FuzzyNumber(*e1 + *other.e1, *x + *other.x, *e2 + *other.e2);
}

FuzzyNumber FuzzyNumber::operator-(const FuzzyNumber& other) const {
    return FuzzyNumber(*e1 - *other.e1, *x - *other.x, *e2 - *other.e2);
}

FuzzyNumber FuzzyNumber::operator*(const FuzzyNumber& other) const {
    double new_e1 = *x * *other.e1 + *other.x * *e1 - *e1 * *other.e1;
    double new_e2 = *x * *other.e2 + *other.x * *e2 + *e2 * *other.e2;
    return FuzzyNumber(new_e1, *x * *other.x, new_e2);
}

FuzzyNumber FuzzyNumber::operator/(const FuzzyNumber& other) const {
    if (*other.x == 0 || *other.e1 == 0 || *other.e2 == 0) {
        return FuzzyNumber(0, 0, 0); // Возвращаем нулевое число, если делитель равен нулю
    }
    double new_e1 = (*x / *other.x) - ((*e1 / *other.x) + (*x * *other.e1) / (*other.x * *other.x));
    double new_e2 = (*x / *other.x) + ((*e2 / *other.x) + (*x * *other.e2) / (*other.x * *other.x));
    return FuzzyNumber(new_e1, *x / *other.x, new_e2);
}

// Операции сравнения
bool FuzzyNumber::operator==(const FuzzyNumber& other) const {
    return (abs(*x - *other.x) < EPS);
}

bool FuzzyNumber::operator!=(const FuzzyNumber& other) const {
    return (abs(*x - *other.x) > EPS);
}

bool FuzzyNumber::operator<(const FuzzyNumber& other) const {
    if (abs(*x - *other.x) > EPS) {
        return (*x < *other.x);
    }
    else
        return false;
}

bool FuzzyNumber::operator>(const FuzzyNumber& other) const {
    if (abs(*x - *other.x) > EPS) {
        return (*x > *other.x);
    }
}

// Оператор вывода
ostream& operator<<(ostream& out, const FuzzyNumber& number) {
    out << "(" << *number.x - *number.e1 << ", " << *number.x << ", " << *number.x + *number.e2 << ")";
    return out;
}

// Оператор ввода
istream& operator>>(istream& in, FuzzyNumber& number) {
    double e1_val, x_val, e2_val;
    in >> *number.e1 >> x_val >> e2_val;
    *number.e1 = e1_val;
    *number.x = x_val;
    *number.e2 = e2_val;

    return in;
}
