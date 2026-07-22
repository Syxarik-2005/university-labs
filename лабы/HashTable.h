#pragma once
#include <iostream>
#include "HashTable2.h"
using namespace std;

template <typename T>
struct Cell {
	bool used = false;
	int key;
	T value;
};

template <typename T>
class HashTable
{
private:
	int capacity;
	int size;
	Cell<T>* arr;
	float k;

	int h(int key);
	int h2(int key);
public:
	HashTable();
	~HashTable();

	T& operator[](int key);
	int getIndex1(int key);
	int getIndex2(int key);
	int getIndex3(int key);
	void remove(int key);
	void expansion();
	void print();
	bool exist(int key);
};

template<typename T>
inline int HashTable<T>::h(int key)
{
	return key % capacity;
}

template<typename T>
inline int HashTable<T>::h2(int key)
{
	int index = (key + 13) % capacity;
	while(index % 2 == 0) {
		index += 1;
	}
	return index;
}

template<typename T>
inline HashTable<T>::HashTable()
{
	capacity = 8;
	size = 0;
	k = 0.6;
	arr = new Cell<T>[capacity];
}

template<typename T>
inline HashTable<T>::~HashTable()
{
	delete[] arr;
}

template<typename T>
inline T& HashTable<T>::operator[](int key)
{
	int index = getIndex1(key);
	//int index = getIndex2(key);
	//int index = getIndex3(key);
	return arr[index].value;
}

template<typename T>
inline int HashTable<T>::getIndex1(int key) //линейная пробирование
{
	int index = h(key);
	while (arr[index].used && arr[index].key != key) {
		index += 1;
		index %= capacity;
	}
	if (!arr[index].used) {
		arr[index] = { true, key };
		++size;
		if ((double)size / capacity >= k) {
			expansion();
			index = getIndex1(key);
		}
	}
	return index;
}

template<typename T>
inline int HashTable<T>::getIndex2(int key) //квадратичное пробирование
{
	int index = h(key);
	int index2 = index;
	int i = 0;
	while (arr[index2].used && arr[index2].key != key) {
		i += 1;
		index2 = (index + i * i) % capacity;
	}
	if (!arr[index2].used) {
		arr[index2] = { true, key };
		++size;
		if ((double)size / capacity >= k) {
			expansion();
			index2 = getIndex2(key);
		}
	}
	return index2;
}

template<typename T>
inline int HashTable<T>::getIndex3(int key) // двойное хеширование
{
	int index = h(key);
	int step = h2(key);
	while (arr[index].used && arr[index].key != key) {
		index += step;
		index %= capacity;
	}
	if (!arr[index].used) {
		arr[index] = { true, key };
		++size;
		if ((double)size / capacity >= k) {
			expansion();
			index = getIndex3(key);
		}
	}
	return index;
}

template<typename T>
inline void HashTable<T>::remove(int key)
{
	int index = getIndex1(key);
	//int index = getIndex2(key);
	//int index = getIndex3(key);
	arr[index].used = false;
}

template<typename T>
inline void HashTable<T>::expansion()
{
	int oldCapacity = capacity;
	capacity *= 2;
	Cell<T>* oldArr = arr;
	arr = new Cell<T>[capacity];
	size = 0;
	for (int i = 0; i < oldCapacity; ++i) {
		if (oldArr[i].used) {
			int index = getIndex1(oldArr[i].key);
			arr[index] = { true , oldArr[i].key, oldArr[i].value };
			++size;
		}
	}
	delete[] oldArr;
}

template<typename T>
inline void HashTable<T>::print()
{
	for (int i = 0; i < capacity; ++i) {
		if (arr[i].used) {
			cout << "[" << arr[i].key << "] - " << arr[i].value << endl;
		}
	}
}



template<typename T>
inline bool HashTable<T>::exist(int key)
{
	int index = h(key);
	while (arr[index].used && arr[index].key != key) {
		index += 1;
		index %= capacity;
	}
	return arr[index].used;
}
