#include <iostream>
#include <vector>
#include <string>
#include <iomanip>
using namespace std;

/*Проверка на наличие чередующихся символов
В заданном trie-дереве (8 слов) найти все слова, в которых символы чередуются
(например, "abab" или "1212"). */
/*
bool chered(const string& word) {
	if (word.length() < 2) return false;
	for (int i = 2; i < word.length(); ++i) {
		if (word[i] != word[i - 2]) return false;
	}
	return word[0] != word[1];
}

struct TrieNode {
	TrieNode* children[26];
	bool isEnd;
	TrieNode() {
		isEnd = false;
		for (int i = 0; i < 26; ++i) {
			children[i] = nullptr;
		}
	}
	~TrieNode() {
		for (int i = 0; i < 26; ++i) {
			delete children[i];
		}
	}
};

class Trie {
	TrieNode* root;

	void collectWords(TrieNode* node, string current, vector<string>& words) const {
		if (!node) return;
		if (node->isEnd) {
			words.push_back(current);
		}
		for (int i=0;i<26;++i) {
			if (node->children[i]) {
				collectWords(node->children[i], current + char('a' + i), words);
			}
		}
	}

public:
	Trie() { root = new TrieNode(); }
	~Trie() { delete root; }
	void insert(const string& word) {
		TrieNode* node = root;
		for (char ch : word) {
			int index = ch - 'a';
			if (index < 0 || index >= 26) continue;
			if (!node->children[index]) node->children[index] = new TrieNode();
			node = node->children[index];
		}
		node->isEnd = true;
	}
	void print() {
		cout << "Слова в дереве: \n";
		vector<string> words;
		collectWords(root, "", words);
		for (const string& word : words) {

				cout << word << "\n";

		}
	}
	vector<string> get() {
		vector<string> all, result;
		collectWords(root, "", all);
		for (const string& word : all) {
			if (chered(word)) {
				result.push_back(word);
			}
		}
		return result;
	}
};

int main() {
	setlocale(LC_ALL, "rus");
	Trie trie;
	vector<string> words = { "apple", "ababa", "level", "1212", "alalala", "apply", "1212", "rediska" };
	for (const string& word : words) {
		trie.insert(word);
	}
	trie.print();
	cout << "------------------------\n";
	vector<string> result = trie.get();
	for (const string& word : result) {
		cout << word << "\n";
	}
} 

//struct HashNode {
//	int key;
//
//};

class HashTable {
	vector<vector<int>> table;
	int M;

	int hash(int key) { return key % M; }
public:
	HashTable(int size) : M(size) {
		table.resize(M);
	}
	void insert(int key) {
		int index = hash(key);
		table[index].push_back(key);
	}
	void print() {
		cout << "Таблица:\n";
		for (int i = 0; i < M; ++i) {
			cout << i << ": ";
			if (table[i].empty()) {
				cout << "[пусто]";
			}
			else {
				for (int key : table[i]) {
					cout << key<<" ";
				}
			}
			cout << endl;
		}
		cout << "-----------------\n";
	}
};

int main() {
	setlocale(LC_ALL, "rus");
	vector<int> keys = { 5,28,19,15,20,33,12,17,10 };
	HashTable ht(9);
	for (int key : keys) {
		ht.insert(key);
	}
	ht.print();
} 

enum class EntryStatus { EMPTY, OCCUPIED };

struct HashNode {
	int key;
	EntryStatus status;
	HashNode() : key(-1), status(EntryStatus::EMPTY) {}
};

class HashTable {
	vector<HashNode> table;
	int M;

	int hash(int key) { return key % 9; }
public:
	HashTable(int size) : M(size) {
		table.resize(M);
	}
	void insert(int key) {
		int h = hash(key);
		for (int i = 0; i < M; ++i) {
			int idx = (h + i) % M;
			if (table[idx].status == EntryStatus::EMPTY) {
				table[idx].status = EntryStatus::OCCUPIED;
				table[idx].key = key;
				return;
			}
		}
		cout << "Ошибка: Таблица заполнена, невозможно вставить ключ " << key << endl;
	}
	void print() {
		cout << "Таблица\n";
		for (int i = 0; i < M; ++i) {
			cout << i << ": ";
			if (table[i].status == EntryStatus::EMPTY) {
				cout << "[пусто]";
			}
			else {
				cout << table[i].key;
			}
			cout << endl;
		}
		cout << "-------------------------------\n";
	}
};

int main() {
	setlocale(LC_ALL, "rus");
	HashTable ht(9);
	vector<int> keys = { 5,28,19,15,20,33,12,17,10 };
	for (int key : keys) {
		ht.insert(key);
	}
	ht.print();
} 
 
//Дана строка : "хэш-таблица".Построить хеш - таблицу(размер 5), где ключи — символы, а значения
//— их частоты.
//Хеш - функция : h(c) = (код буквы) mod 5. Вывести таблицу и найти частоту символа 'а'.

struct HashNode {
	char key;
	int count;
};

class HashTable {
	vector<vector<HashNode>> table;
	int M;

	int hash(char key) { return (unsigned)key % M; }
public:
	HashTable(int size) : M(size) {
		table.resize(M);
	}
	void insert(char key) {
		int h = hash(key);
		for (auto& node : table[h]) {
			if (node.key == key) {
				node.count++;
				return;
			}
		}
		table[h].push_back({key, 1});
	}
	void print() {
		cout << "Таблица\n";
		for (int i = 0; i < M; ++i) {
			cout << i << ": ";
			if (table[i].empty()) {
				cout << "[пусто]";
			}
			else {
				for (const auto& node : table[i]) {
					cout << "-> (" << node.key << ", " << node.count << ") ";
				}
			}
			cout << endl;
		}
	}
	int getfreq(char ch) {
		int h = hash(ch);
		for (const auto& node : table[h]) {
			if (node.key == ch) {
				return node.count;
			}
		}
		return 0;
	}
}; 

int main() {
	setlocale(LC_ALL, "rus");
	HashTable ht(5);
	string text = "хэш-таблица";
	for (char ch : text) {
		ht.insert(ch);
	}
	ht.print();
	char charFind = 'а';
	cout << "Частота " << charFind << " равна " << ht.getfreq(charFind);
} 
*/
struct TrieNode {
	TrieNode* children[26];
	bool isEnd;
	TrieNode() {
		isEnd = false;
		for (int i = 0; i < 26; ++i) {
			children[i] = nullptr;
		}
	}
	~TrieNode() {
		for (int i = 0; i < 26; ++i) {
			delete children[i];
		}
	}
};

class Trie {
	TrieNode* root;

	void collectWords(TrieNode* node, string current, vector<string>& words) {
		if (!node) return;
		if (node->isEnd) {
			words.push_back(current);
		}
		for (int i = 0; i < 26; ++i) {
			if (node->children[i]) {
				collectWords(node->children[i], current + char('a' + i), words);
			}
		}
	}
	bool isLeaf(TrieNode* node) {
		for (int i = 0; i < 26; ++i) {
			if (node->children[i]) return false;
		}
		return true;
	}
	bool removeHelper(TrieNode* node, const string& word, int depth) {
		if (!node) return false;
		if (word.length() == depth) {
			if (node->isEnd) node->isEnd = false;
			return isLeaf(node);
		}
		int index = word[depth] - 'a';
		if (!node->children[index]) return false;
		if (removeHelper(node->children[index], word, depth + 1)) {
			delete node->children[index];
			node->children[index] = nullptr;
			return !node->isEnd && isLeaf(node);
		}
		return false;
	}
public:
	Trie() { root = new TrieNode(); }
	~Trie() { delete root; }
	void insert(const string& word) {
		TrieNode* node = root;
		for (char ch : word) {
			int idx = ch - 'a';
			if (!node->children[idx]) node->children[idx] = new TrieNode();
			node = node->children[idx];
		}
		node->isEnd = true;
	}
	void remove(const string& word) {
		removeHelper(root, word, 0);
	}
	void print() {
		cout << "Дерево Trie:\n";
		vector<string> result;
		collectWords(root, "", result);
		for (const string& word : result) {
			cout << word << "\n";
		}
		cout << "---------------------\n";
	}
	void removeSubstr(const string& substr) {
		vector<string> all; collectWords(root, "", all);
		for (const string& word : all) {
			if (word.find(substr) != string::npos) {
				remove(word);
			}
		}
	}
};

int main() {
	setlocale(LC_ALL, "rus");
	Trie trie;
	vector<string> words = { "apple","apply","apricot","ananas", "banana", "painapple", "kiwi", "calibri", "kanat", "kenguru" };
	for (const string& word : words) {
		trie.insert(word);
	}
	trie.print();
	string substr;
	cout << "Введите подстроку ";
	cin >> substr;
	trie.removeSubstr(substr);
	trie.print();
}