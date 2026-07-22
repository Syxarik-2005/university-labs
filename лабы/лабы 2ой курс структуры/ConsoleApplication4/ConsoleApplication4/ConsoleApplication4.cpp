#include <iostream>
#include <fstream>
#include <string>

using namespace std;

template <typename T>
struct Node {
	T value; // Значение, которое хранит узел.В Trie<char> это символ, в CompTree это строка
	Node* letters[26]; // Массив указателей на дочерние узлы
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
	for (int i = 0; i < 26; ++i) {
		letters[i] = nullptr;
	}
	end = false;
	count = 0;
}

template<typename T>
Node<T>::Node()
{
	for (int i = 0; i < 26; ++i) {
		letters[i] = nullptr;
	}
	end = false;
	count = 0;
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
Node<T>* Trie<T>::remove(Node<T>* node, string word, int index)
{
	if (index == word.length()) {
		if (node->end) {
			node->end = false;
			node->count = 0;
			for (int i = 0; i < 26; ++i) {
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
	for (int i = 0; i < 26; ++i) {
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
	for (int i = 0; i < 26; ++i) {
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
	for (int i = 0; i < 26; ++i) {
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
	for (int i = 0; i < 26; ++i) {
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
			recTack2(node->letters[i], parametr, word + node->letters[i]->value, out, sign);
		}
	}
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
	for (int i = 0; i < 26; ++i) {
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
		for (int i = 0; i < 26; ++i) {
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


class CompTree : public Trie<string>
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


Node<string>* CompTree::remove(Node<string>* node, string word)
{
	// Базовый случай: дошли до несуществующего узла. Ничего не делаем
	if (node == nullptr) return nullptr;
	for (int i = 0; i < node->value.size(); ++i) { // Проверяем, соответствует ли начало слова `word` значению текущего узла `node`
		if (word[i] != node->value[i]) {  // Если есть несовпадение, значит, слова `word` в этой ветке нет. Ничего не меняем и возвращаем узел как есть
			return node; 
		}
	}
	word = word.substr(node->value.size()); // Если префикс совпал, отрезаем его от слова
	if (word.empty()) { // Проверяем, куда двигаться дальше
		// --- СЛУЧАЙ А: СЛОВО НАЙДЕНО ---
		// Мы дошли до конца слова, и оно заканчивается в текущем узле `node`.
		// Просто уменьшаем счётчик. Если слово встречалось много раз, мы его не удаляем
		--node->count;
		if (node->count == 0) { // Если счётчик дошел до нуля, слово действительно нужно удалить
			node->end = false; // Помечаем, что здесь больше не конец слова
			// Теперь нужно решить, что делать с самим узлом
			int count = 0;
			for (int i = 0; i < 26; ++i) {
				if (node->letters[i]) {
					++count;
				}
			}
			if (count == 0) { //  // A1: У узла нет потомков. Он стал "висячим". Удаляем его
				delete node;
				return nullptr;
			}
			if (count == 1) { // A2: У узла ОДИН потомок. Он стал промежуточным звеном. Это кандидат на слияние (merge)!
				mergeNodes(node);
				return node;
			}
			if (count > 1) {   // A3: У узла >1 потомка. Он является точкой ветвления
				return node; // Ничего не делаем, просто оставляем его как узел-развилку
			}
		}
		else return node; // Если count > 0, просто возвращаем узел с уменьшенным счетчиком
	}
	else {
		// --- СЛУЧАЙ B: НУЖНО ИДТИ ГЛУБЖЕ ---
	   // Слово `word` еще не закончилось, ищем потомка.
	   // Рекурсивно вызываем remove для нужного потомка.
		node->letters[c2i(word[0])] = remove(node->letters[c2i(word[0])], word);
		// После возврата из рекурсии, нужно проверить, не стал ли ТЕКУЩИЙ узел
		// кандидатом на слияние (например, если у него удалили одного из двух потомков).

		// Если текущий узел - это конец другого слова или корень, его нельзя сливать
		if (node->end || node == root) {
			return node;
		}
		// Считаем, сколько потомков осталось у текущего узла
		int count = 0;
		for (int i = 0; i < 26; ++i) {
			if (node->letters[i]) {
				++count;
			}
		}
		// B1: Если остался один потомок, сливаем
		if (count == 1) {
			mergeNodes(node);
			return node;
		}
		// B2: Если 0 или >1, ничего не делаем
		if (count > 1) {
			return node;
		}
	}
	return nullptr;
}

void CompTree::deleteChildren(Node<string>* node)
{
	if (node == nullptr) return;
	for (int i = 0; i < 26; ++i) {
		deleteChildren(node->letters[i]);
	}
	delete node;
}

void CompTree::print(Node<string>* node, string word)
{
	word += node->value;
	if (node->end == true) {
		cout << word << " (" << node->count << ")\n";
	}
	for (int i = 0; i < 26; ++i) {
		if (node->letters[i] != nullptr) {
			print(node->letters[i], word);
		}
	}
}

void CompTree::printFile(Node<string>* node, string word, ofstream& out)
{
	word += node->value;
	if (node->end == true) {
		out << word << " (" << node->count << ")\n";
	}
	for (int i = 0; i < 26; ++i) {
		if (node->letters[i] != nullptr) {
			printFile(node->letters[i], word, out);
		}
	}
}

void CompTree::mergeNodes(Node<string>* node) // Просто переносим value, end, count, letters потомка в родителя, а затем удаляем потомка. (слияние)
{
	Node<string>* help = nullptr; // Ищем единственного потомка
	for (int i = 0; i < 26; ++i) {
		if (node->letters[i]) {
			help = node->letters[i];
			break;
		}
	}
	if (help == nullptr) return;
	node->value += help->value; // Склеиваем строки родителя и потомка
	// Родитель "наследует" свойства потомка (статус конца, счётчик)
	node->end = help->end;
	node->count = help->count;
	// Родитель "забирает" всех детей у своего потомка
	for (int i = 0; i < 26; ++i) {
		node->letters[i] = help->letters[i];
		help->letters[i] = nullptr; 
	}
	delete help;// Удаляем теперь уже ненужный узел-потомок
}

void CompTree::recTack2(Node<string>* node, int parametr, string word, ofstream& out, char sign)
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
			recTack2(node->letters[i], parametr, word + node->letters[i]->value, out, sign);
		}
	}
}

void CompTree::compress(Node<string>* node)
{
	int count = 0; // Счётчик потомков
	// Считаем потомков только если узел не является концом слова и не корень
	for (int i = 0; i < 26 && node->end == false && node != root; ++i) {
		if (node->letters[i]) {
			++count;
		}
	}
	// Условие для слияния: у узла ровно один потомок, и сам узел не является концом слова
	if (count == 1) { 
		mergeNodes(node);// Сливаем с единственным потомком
		compress(node); // после слияния нужно снова проверить текущий узел
	}
	else { // Если слияние невозможно, рекурсивно вызываем сжатие для всех потомков
		for (int i = 0; i < 26; ++i) {
			if (node->letters[i]) compress(node->letters[i]);
		}
	}
}

CompTree::CompTree()
{
	root = new Node<string>;
}

CompTree::~CompTree()
{
	deleteChildren(root);
}

void CompTree::insert(string word)
{
	int index1 = 0; // индекс в слове, которое вставляем word
	int index2 = 0; // индекс в строке узла (node->value)
	Node<string>* node = root;
	// идём посимвольно, сравнивая буквы word и node->value
	for (; index1 < word.size(); ++index1) {
		// Ситуация 1: Мы полностью прошли строку текущего узла (node->value). Нужно перейти к потомку
		if (index2 == node->value.size()) { 
			if (node->letters[c2i(word[index1])]) { // Проверяем, есть ли потомок для следующей буквы нашего слова
				node = node->letters[c2i(word[index1])]; // Если есть, переходим к нему
				index2 = 0; // Сбрасываем индекс для новой строки узла
			}
			else { // Если потомка нет, значит, оставшаяся часть слова — это новая ветка.
				node->letters[c2i(word[index1])] = new Node<string>(word.substr(index1)); // Создаем новый узел с остатком слова и выходим.
				node->letters[c2i(word[index1])]->end = true;
				node->letters[c2i(word[index1])]->count = 1;
				return; // Вставка завершена
			}
		}
		// Ситуация 2: Обнаружили несовпадение символов.
		// Это самая важная часть: узел нужно разделить (split).
		if (node->value[index2] != word[index1]) {
			// Разделение (split), чтобы разделить текущий узел в точке несовпадения
			splitNode(node, index2);
			insert(word); // Вставка повторно, уже в разветвлённую структуру
			return;
		}
		++index2; // Если символы совпали, просто двигаемся дальше по индексам
	}
	node->end = true;
	++node->count;
}


int CompTree::search(string word)
{
	int index1 = 0;
	int index2 = 0;
	Node<string>* node = root;
	for (; index1 < word.size(); ++index1) {
		if (index2 == node->value.size()) {
			if (node->letters[c2i(word[index1])]) {
				node = node->letters[c2i(word[index1])];
				index2 = 0;
			}
			else return 0;
		}
		if (word[index1] == node->value[index2]) {
			++index2;
		}
		else return 0;
	}
	if (index2 == node->value.size() && node->end) {
		return node->count;
	}
	return 0;
}

void CompTree::remove(string word)
{
	root = remove(root, word);
}

int CompTree::c2i(char c)
{
	return c - 'a';
}

void CompTree::compress()
{
	compress(root);
}

void CompTree::print()
{
	for (int i = 0; i < 26; ++i) {
		if (root->letters[i] != nullptr) {
			print(root->letters[i], "");
		}
	}
}

void CompTree::printFile(string fileName)
{
	ofstream file(fileName);
	if (file.is_open()) {
		for (int i = 0; i < 26; ++i) {
			if (root->letters[i] != nullptr) {
				printFile(root->letters[i], "", file);
			}
		}
		file.close();
	}
}

void CompTree::task2(int parametr, string name, char sign)
{
	ofstream file(name);
	if (file.is_open()) {
		recTack2(root, parametr, "", file, sign);
		file.close();
	}
}

void CompTree::splitTree(Node<string>* node) {
	if (node->value.length() > 1) {
		splitNode(node, 1);
	}
	for (int i = 0; i < 26; ++i) { // идём по дереву
		if (node->letters[i] != nullptr)
			splitTree(node->letters[i]);
	}
}

void CompTree::splitNode(Node<string>* node, int index) {
	Node<string>* help = new Node<string>; // создаёт новый узел, который станет потомком
	help->value = node->value.substr(index); // В него кладём "хвост" строки из разделяемого узла
	node->value = node->value.substr(0, index); // Укорачиваем строку в текущем узле до места разделения
	// Новый узел "наследует" все свойства старого (статус конца слова, счётчик и всех потомков)
	help->end = node->end;
	help->count = node->count;
	for (int i = 0; i < 26; ++i) {
		help->letters[i] = node->letters[i];
		node->letters[i] = nullptr; // У старого узла забираем всех потомков
	}
	// Текущий узел теперь не является концом слова(он стал промежуточным)
	node->count = 0;
	node->end = false;
	// Делаем новый узел `help` потомком текущего узла
	node->letters[help->value[0] - 'a'] = help; // Индекс для потомка берется по первой букве "хвоста"
}

void CompTree::splitTree() {
	splitTree(root);
}

// Функция для очистки слова от пунктуации и приведения к нижнему регистру
string clear(string word) {
	string newWord = "";
	int phase = 0;
	for (char c : word) {
		if (c >= 'A' && c <= 'Z') {
			c = 'a' + c - 'A';
		}
		if (phase == 0 && c >= 'a' && c <= 'z') {
			++phase;
		}
		if (phase == 1) {
			if (c >= 'a' && c <= 'z') {
				newWord += c;
			}
			else ++phase;
		}
		if (phase == 2) {
			if (c >= 'a' && c <= 'z') {
				return "";
			}
		}
	}
	return newWord;
}

int main()
{
	setlocale(LC_ALL, "rus"); 
	CompTree tree;
	ifstream file("file.txt");
	if (file.is_open()) {
		string word;
		cout << "Чтение файла и построение дерева..." << endl;
		while (file >> word) {
			word = clear(word);
			if (!word.empty()) {
				tree.insert(word);
			}
		}
		file.close();
		cout << "Дерево построено. Вывод содержимого:" << endl;
		tree.print();
	}
	else {
		cout << "Не удалось открыть файл. " << endl;
	}
}
