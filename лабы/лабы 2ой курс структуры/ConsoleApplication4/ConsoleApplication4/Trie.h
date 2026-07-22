#pragma once
#include <iostream>
#include <fstream>
#include <string>
using namespace std;

template <typename T>
struct Node {
	T value;
	Node* letters[26];
	bool end;
	int count;

	Node(T letter);
	Node();
};
template <typename T>
class Trie
{
protected:
	Node<T>* root;

	Node<T>* remove(Node<T>* node, string word, int index);
	void deleteChildren(Node<T>* node);
	void print(Node<T>* node, string word);
	void printFile(Node<T>* node, string word, ofstream& out);

	void recTack2(Node<T>* node, int parametr, string word, ofstream& out, char sign);
public:
	Trie();
	~Trie();
	void insert(string word);
	bool search(string word);
	void remove(string word);
	
	void print();
	void printFile(string fileName);

	void task2(int parametr, string name, char sign);
};
template <typename T>
Node<T>::Node(T letter)
{
	value = letter;
	for (int i = 0;i < 26;++i) {
		letters[i] = nullptr;
	}
	end = false;
	count = 0;
}
template<typename T>
Node<T>::Node()
{
	for (int i = 0;i < 26;++i) {
		letters[i] = nullptr;
	}
	end = false;
	count = 0;
}
template <typename T>
Node<T>* Trie<T>::remove(Node<T>* node, string word, int index)
{
	if (index == word.length()) {
		if (node->end) {
			node->end = false;
			node->count = 0;
			for (int i = 0; i < 26;++i) {
				if (node->letters[i] != nullptr) {
					return node;
				}
			}
			delete node;
			return nullptr;
		}
		else {
			return node;
		}
	}
	if (node->letters[word[index] - 'a'] == nullptr) return node;
	node->letters[word[index] - 'a'] = remove(node->letters[word[index] - 'a'], word, index + 1);
	if (node->letters[word[index] - 'a'] != nullptr) {
		return node;
	}
	if (node->end == true) {
		return node;
	}
	for (int i = 0; i < 26;++i) {
		if (node->letters[i] != nullptr) {
			return node;
		}
	}
	delete node;
	return nullptr;
}
template <typename T>
void Trie<T>::deleteChildren(Node<T>* node)
{
	if (node == nullptr) return;
	for (int i = 0; i < 26;++i) {
		deleteChildren(node->letters[i]);
	}
	delete node;
}
template <typename T>
void Trie<T>::print(Node<T>* node, string word)
{
	word += node->value;
	if (node->end == true) {
		cout << word << " (" << node->count << ")\n";
	}
	for (int i = 0; i < 26;++i) {
		if (node->letters[i] != nullptr) {
			print(node->letters[i], word);
		}
	}
}
template <typename T>
void Trie<T>::printFile(Node<T>* node, string word, ofstream& out)
{
	word += node->value;
	if (node->end == true) {
		out << word << " (" << node->count << ")\n";
	}
	for (int i = 0; i < 26;++i) {
		if (node->letters[i] != nullptr) {
			printFile(node->letters[i], word, out);
		}
	}
}
template <typename T>
void Trie<T>::recTack2(Node<T>* node, int parametr, string word, ofstream& out, char sign)
{
	if (node->end == true) {
		if (sign == '=' && word.size() == parametr) {
			out << word;
			return;
		}
		if (sign == '>' && word.size() > parametr) {
			out << word;
		}
		if (sign == '<' && word.size() < parametr) {
			out << word;
			if (word.size() == parametr - 1) return;
		}
	}
	for (int i = 0; i < 26; ++i) {
		if (node->letters[i]) {
			recTack2(node->letters[i], parametr, word + node->letters[i].value, out, sign);
		}
	}
}
template <typename T>
Trie<T>::Trie()
{
	root = new Node<T>();
}
template <typename T>
Trie<T>::~Trie()
{
	deleteChildren(root);
}
template <typename T>
void Trie<T>::insert(string word)
{
	Node<T>* node = root;
	for (char c : word) {
		if (node->letters[c - 'a'] == nullptr) {
			node->letters[c - 'a'] = new Node<T>(c);
		}
		node = node->letters[c - 'a'];
	}
	node->end = true;
	++node->count;
}
template <typename T>
bool Trie<T>::search(string word)
{
	Node<T>* node = root;
	for (char c : word) {
		if (node->letters[c - 'a'] == nullptr) {
			return false;
		}
		node = node->letters[c - 'a'];
	}
	return node->end;
}
template <typename T>
void Trie<T>::remove(string word)
{
	root = remove(root, word, 0);
}
template <typename T>
void Trie<T>::print()
{
	for (int i = 0; i < 26;++i) {
		if (root->letters[i] != nullptr) {
			print(root->letters[i], "");
		}
	}
}
template <typename T>
void Trie<T>::printFile(string fileName)
{
	ofstream file(fileName);
	if (file.is_open()) {
		for (int i = 0; i < 26;++i) {
			if (root->letters[i] != nullptr) {
				printFile(root->letters[i], "", file);
			}
		}
		file.close();
	}
}
template <typename T>
void Trie<T>::task2(int parametr, string name, char sign)
{
	ofstream file(name);
	if (file.is_open()) {
		recTack2(root, parametr, "", file, sign);
		file.close();
	}
}

