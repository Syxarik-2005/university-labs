#pragma once

#include <iostream>
#include <stdexcept>

using namespace std;

template <typename T>
class FlexibleArray {
private:
    T* data;  // Указатель на массив данных
    size_t size;  // Текущий размер массива
    size_t capacity;  // Вместимость массива
    void resize();  // Функция для изменения размера массива

public:
    FlexibleArray(size_t initialCapacity = 10);  // Конструктор
    FlexibleArray(const FlexibleArray<T>& other);  // Конструктор копирования
    FlexibleArray& operator=(const FlexibleArray<T>& other);  // Оператор присваивания
    ~FlexibleArray();  // Деструктор

    void push_back(const T& value);  // Добавление элемента в конец массива
    void pop_back();  // Удаление последнего элемента
    size_t getSize() const;  // Получение текущего размера
    size_t getCapacity() const;  // Получение емкости

    // Арифметические операции
    FlexibleArray operator+(const FlexibleArray& other) const;  // Сложение
    FlexibleArray operator-(const FlexibleArray& other) const;  // Разность
    bool operator==(const FlexibleArray& other) const;  // Проверка на равенство
    bool operator!=(const FlexibleArray& other) const;  // Проверка на неравенство

    // Итераторы
    T& operator[](size_t index);  // Доступ к элементу
    const T& operator[](size_t index) const;  // Доступ к элементу (константный)

    class Iterator {
    private:
        FlexibleArray<T>& array;
        size_t index;

    public:
        Iterator(FlexibleArray<T>& arr, size_t idx) : array(arr), index(idx) {}

        T& operator*() {
            return array[index];
        }

        Iterator& operator++() {
            index++;
            return *this;
        }

        bool operator!=(const Iterator& other) const {
            return index != other.index;
        }
    };

    Iterator begin() {
        return Iterator(*this, 0);
    }

    Iterator end() {
        return Iterator(*this, size);
    }

    // Дружественная функция для вывода
    template <typename U>
    friend ostream& operator<<(ostream& out, const FlexibleArray<U>& array);
};

// Реализация методов класса FlexibleArray

template <typename T>
FlexibleArray<T>::FlexibleArray(size_t initialCapacity) : size(0), capacity(initialCapacity) {
    if (initialCapacity <= 0) {
        throw invalid_argument("Начальная емкость должна быть больше 0.");
    }
    data = new T[capacity];
}

template <typename T>
FlexibleArray<T>::FlexibleArray(const FlexibleArray<T>& other) : size(other.size), capacity(other.capacity) {
    data = new T[capacity];
    std::copy(other.data, other.data + size, data);
}

template <typename T>
FlexibleArray<T>& FlexibleArray<T>::operator=(const FlexibleArray<T>& other) {
    if (this != &other) {
        delete[] data;
        size = other.size;
        capacity = other.capacity;
        data = new T[capacity];
        std::copy(other.data, other.data + size, data);
    }
    return *this;
}

template <typename T>
FlexibleArray<T>::~FlexibleArray() {
    delete[] data;
}

template <typename T>
void FlexibleArray<T>::resize() {
    capacity *= 2;
    T* newData = new T[capacity];
    std::copy(data, data + size, newData);
    delete[] data;
    data = newData;
}

template <typename T>
void FlexibleArray<T>::push_back(const T& value) {
    if (size == capacity) {
        resize();
    }
    data[size++] = value;
}

template <typename T>
void FlexibleArray<T>::pop_back() {
    if (size > 0) {
        size--;
    }
}

template <typename T>
size_t FlexibleArray<T>::getSize() const {
    return size;
}

template <typename T>
size_t FlexibleArray<T>::getCapacity() const {
    return capacity;
}

template <typename T>
FlexibleArray<T> FlexibleArray<T>::operator+(const FlexibleArray& other) const {
    FlexibleArray result(size + other.size);
    for (size_t i = 0; i < size; ++i) {
        result.push_back(data[i]);
    }
    for (size_t i = 0; i < other.size; ++i) {
        result.push_back(other.data[i]);
    }
    return result;
}

template <typename T>
FlexibleArray<T> FlexibleArray<T>::operator-(const FlexibleArray& other) const {
    FlexibleArray result;
    for (size_t i = 0; i < size; ++i) {
        bool found = false;
        for (size_t j = 0; j < other.size; ++j) {
            if (data[i] == other.data[j]) {
                found = true;
                break;
            }
        }
        if (!found) {
            result.push_back(data[i]);
        }
    }
    return result;
}

template <typename T>
bool FlexibleArray<T>::operator==(const FlexibleArray& other) const {
    if (size != other.size) {
        return false;
    }
    for (size_t i = 0; i < size; ++i) {
        if (data[i] != other.data[i]) {
            return false;
        }
    }
    return true;
}

template <typename T>
bool FlexibleArray<T>::operator!=(const FlexibleArray& other) const {
    return !(*this == other);
}

template <typename T>
T& FlexibleArray<T>::operator[](size_t index) {
    if (index >= size) {
        throw out_of_range("Индекс вне диапазона");
    }
    return data[index];
}

template <typename T>
const T& FlexibleArray<T>::operator[](size_t index) const {
    if (index >= size) {
        throw out_of_range("Индекс вне диапазона");
    }
    return data[index];
}

template <typename U>
ostream& operator<<(ostream& out, const FlexibleArray<U>& array) {
    for (size_t i = 0; i < array.size; ++i) {
        out << array.data[i] << " ";
    }
    return out;
}