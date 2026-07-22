#pragma once
#include <string>
#include <sstream>

template <typename T>
class Set
{
private:
	T* elements;
	size_t size;
	size_t capacity;

	void resize();
public:
	Set();
	Set(const Set& other);
	Set& operator=(const Set & other);
	~Set();

	bool contains(const T& element) const;
	void add(const T& element);
	void remove(const T& element);

	Set unionWith(const Set& other) const;
	Set intersectWith(const Set& other) const;
	Set differenceWith(const Set& other) const;
	bool isSubsetOf(const Set& other) const;

	std::string toString() const; 

	class Iterator {
	private:
		T* ptr;
	public:
		Iterator() : ptr(nullptr) {};
		Iterator(T* p) : ptr(p) {};
		Iterator(const Iterator& obj) {
			ptr = new T;
			*this = obj;
		}
		Iterator& operator++() {
			++ptr;
			return *this;
		}

		const T& operator*() {
			if (ptr != nullptr) { return *ptr; }
		}
		bool operator!=(Iterator& p) const { return ptr != p.ptr; }
	};
	Iterator begin() const { return Iterator(elements); }
	Iterator end() const { return Iterator(elements + size); }
};

template<typename T>
void Set<T>::resize()
{
	capacity *= 2;
	T* newElements = new  T[capacity];
	for (size_t i = 0; i < size; ++i) {
		newElements[i] = elements[i];
	}
	delete[] elements;
	elements = newElements;
}

template <typename T>
Set<T>::Set() : size(0), capacity(10) {
	elements = new T[capacity];
}

template<typename T>
Set<T>::Set(const Set& other) : size(other.size), capacity(other.capacity)
{
	elements = new T[capacity];
	for (size_t i = 0; i < size; ++i) {
		elements[i] = other.elements[i];
	}
}

template<typename T>
Set<T>& Set<T>::operator=(const Set& other)
{
	if (this != &other) {
		size = other.size;
		capacity = other.capacity;
		elements = new T[capacity];
		for (size_t i = 0; i < size; ++i) {
			elements[i] = other.elements[i];
		}
	}
	return *this;
}

template<typename T>
Set<T>::~Set()
{
	delete[] elements;
}

template<typename T>
bool Set<T>::contains(const T& element) const
{
	for (size_t i = 0; i < size; ++i) {
		if (elements[i] == element) {
			return true;
		}
	}
	return false;
}

template<typename T>
void Set<T>::add(const T& element)
{
	if (contains(element)) return;
	if (size == capacity) {
		resize();
	}
	elements[size++] = element;
}

template<typename T>
void Set<T>::remove(const T& element)
{
	if (contains(element)) {
		for (size_t i = 0; i < size; ++i) {
			if (elements[i] == element) {
				for (size_t j = i; j < size - 1; ++j) {
					elements[j] = elements[j + 1];
				}
				--size;
				return;
			}
		}
	}
}

template<typename T>
Set<T> Set<T>::unionWith(const Set<T>& other) const
{
	Set<T> result;
	for (size_t i = 0; i < size; ++i) {
		result.add(elements[i]);
	}
	for (size_t i = 0; i < other.size; ++i) {
		result.add(other.elements[i]);
	}
	return result;
}

template<typename T>
Set<T> Set<T>::intersectWith(const Set<T>& other) const
{
	Set<T> result;
	for (size_t i = 0; i < size; ++i) {
		if (other.contains(elements[i])) {
			result.add(elements[i]);
		}
	}
	return result;
}

template<typename T>
Set<T> Set<T>::differenceWith(const Set<T>& other) const
{
	Set<T> result;
	for (size_t i = 0; i < size; ++i) {
		if (!other.contains(elements[i])) {
			result.add(elements[i]);
		}
	}
	return result;
}

template<typename T>
bool Set<T>::isSubsetOf(const Set<T>& other) const
{
	for (size_t i = 0; i < size; ++i) {
		if (!other.contains(elements[i])) {
			return false;
		}
	}
	return true;;
}

template <typename T>
std::string Set<T>::toString() const {
	std::ostringstream oss;
	oss << "{ ";
	for (size_t i = 0; i < size; ++i) {
		oss << elements[i];
		if (i < size - 1) {
			oss << ", ";
		}
	}
	oss << " }";
	return oss.str();
}


