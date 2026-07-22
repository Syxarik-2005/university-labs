#pragma once
#include <list>
#include <iostream>
using namespace std;

template <typename T>
struct Node {
	string key;
	T value;
};

template <typename T>
class HashTable2
{
private:
	int capacity;
	int size;
	float k;
	List<Node<T>>* arr;

	int h(string key);

public:
	HashTable2();
	~HashTable2();

	T& operator[](string key);
	void remove(string key);
	void expansion();
	void print();
	bool exist(string key);
};

template<typename T>
inline int HashTable2<T>::h(string key)
{
	long long int i = 0;
	for (char c : key) {
		i = i * 13 + c;
	}
	return i % capacity;
}

template<typename T>
inline HashTable2<T>::HashTable2()
{
	capacity = 8;
	size = 0;
	k = 0.6;
	arr = new List<Node<T>>[capacity];
}

template<typename T>
inline HashTable2<T>::~HashTable2()
{
	delete[] arr;
}

template<typename T>
inline T& HashTable2<T>::operator[](string key)
{
	int index = h(key);
	for (Node<T>& i : arr[index]) {
		if (i.key == key) {
			return i.value;
		}
	}
	arr[index].push_back(Node(key));
	return arr[index].back().value;
}

template<typename T>
inline void HashTable2<T>::remove(string key)
{
	int index = h(key);
	for (auto it = arr[index].begin(); it != arr[index].end(); ++it) {
		if (it->key == key) {
			arr[index].remove(it);
			return;
		}
	}
}

template<typename T>
inline bool HashTable2<T>::exist(string key) {
	int index = h(key);
	for (Node<T>& i : arr[index]) {
		if (i.key == key) {
			return true;
		}
	}
	return false;
}

template<typename T>
inline void HashTable2<T>::expansion() {
	int oldCapacity = capacity;
	capacity *= 2;
	List<Node<T>>* oldArr = arr;
	arr = new List<Node<T>>[capacity];
	for (int i = 0; i < oldCapacity; ++i) {
		for (Node<T>& j : oldArr[i]) {
			int index = h(j.key);
			arr[index].push_back({ j.key, j.value })
		}
	}
	delete[] oldArr;
}