#pragma once
#include <iostream>
#include <fstream>
#include <string>
#include "Trie.h"
using namespace std;

class CompTree: public Trie<string>
{
private:
	Node<string>* root;

	Node<string>* remove(Node<string>* node, string word);
	void deleteChildren(Node<string>* node);
	void print(Node<string>* node, string word);
	void printFile(Node<string>* node, string word, ofstream& out);
	void mergeNodes(Node<string>* node);
	void recTack2(Node<string>* node, int parametr, string word, ofstream& out, char sign);
	void compress(Node<string>* node);
	void splitTree(Node<string>* node);
	void splitNode(Node<string>* node, int index);
public:
	CompTree();
	~CompTree();
	void insert(string word);
	int search(string word);
	void remove(string word);
	int c2i(char c);
	void splitTree();

	void compress();

	void print();
	void printFile(string fileName);

	void task2(int parametr, string name, char sign);
};

