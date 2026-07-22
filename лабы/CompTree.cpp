#include "CompTree.h"

Node<string>* CompTree::remove(Node<string>* node, string word)
{
	if (node == nullptr) return nullptr;
	for (int i = 0; i < node->value.size(); ++i) {
		if (word[i] != node->value[i]) {
			return node;
		}
	}
	word = word.substr(node->value.size());
	if (word.empty()) {
		--node->count;
		if (node->count == 0) {
			node->end = false;
			int count = 0;
			for (int i = 0; i < 26; ++i) {
				if (node->letters[i]) {
					++count;
				}
			}
			if (count == 0) {
				delete node;
				return nullptr;
			}
			if (count == 1) {
				mergeNodes(node);
				return node;
			}
			if (count > 1) {
				return node;
			}
		}
		else return 0;
	}
	else {
		node->letters[c2i(word[0])] = remove(node->letters[c2i(word[0])], word);
		if (node->end || node == root) {
			return node;
		}
		int count = 0;
		for (int i = 0; i < 26; ++i) {
			if (node->letters[i]) {
				++count;
			}
		}
		if (count == 1) {
			mergeNodes(node);
			return node;
		}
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
	for (int i = 0; i < 26;++i) {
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
	for (int i = 0; i < 26;++i) {
		if (node->letters[i] != nullptr) {
			printFile(node->letters[i], word, out);
		}
	}
}

void CompTree::mergeNodes(Node<string>* node)
{
	Node<string>* help = nullptr;
	for (int i = 0; i < 26; ++i) {
		if (node->letters[i]) {
			help = node->letters[i];
			break;
		}
	}
	if (help == nullptr) return;
	node->value += help->value;
	node->end = help->end;
	node->count = help->count;
	for (int i = 0; i < 26; ++i) {
		node->letters[i] = help->letters[i];
	}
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
	int count = 0;
	for (int i = 0; i < 26 && node->end == false && node!= root; ++i) {
		if (node->letters[i]) {
			++count;
		}
	}
	if (count == 1) {
		mergeNodes(node);
		compress(node);
	}
	else {
		for (int i = 0; i < 26; ++i) {
			if(node->letters[i]) compress(node->letters[i]);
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
	int index1 = 0;
	int index2 = 0;
	Node<string>* node = root;
	for (;index1 < word.size(); ++index1) {
		if (index2 == node->value.size()) {
			if (node->letters[c2i(word[index1])]) {
				node = node->letters[c2i(word[index1])];
				index2 = 0;
			}
			else {
				node->letters[c2i(word[index1])] = new Node<string>{ word.substr(index1) };
				node->letters[c2i(word[index1])]->end = true;
				node->letters[c2i(word[index1])]->count = 1;
				return;
			}
		}
		if (word[index1] == node->value[index2]) {
			++index2;
		}
		else if (word[index1] != node->value[index2]) {
			Node<string>* help = new Node<string>{ node->value.substr(index2) };
			for (int i = 0; i < 26;++i) {
				help->letters[i] = node->letters[i];
				node->letters[i] = nullptr;
			}
			help->end = node->end;
			help->count = node->count;
			node->end = false;
			node->count = 0;
			node->value = node->value.substr(0, index2);
			node->letters[c2i(help->value[0])] = help;
			node->letters[c2i(word[index1])] = new Node<string>{ word.substr(index1) };
			node->letters[c2i(word[index1])]->count = 1;
			node->letters[c2i(word[index1])]->end = true;
			return;
		}
	}
	if (index2 == node->value.length()) {
		node->end = true;
		++node->count;
		return;
	}
	if (index2 < node->value.length()) {
		Node<string>* help = new Node<string>{ node->value.substr(index2) };
		for (int i = 0; i < 26;++i) {
			help->letters[i] = node->letters[i];
			node->letters[i] = nullptr;
		}
		help->end = node->end;
		help->count = node->count;
		node->value = node->value.substr(0, index2);
		node->letters[c2i(help->value[0])] = help;
		node->end = true;
		node->count = 1;
	}
	return;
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
	for (int i = 0; i < 26;++i) {
		if (root->letters[i] != nullptr) {
			print(root->letters[i], "");
		}
	}
}

void CompTree::printFile(string fileName)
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
	for (int i = 0; i < 26; ++i) {
		if (node->letters[i] != nullptr)
			splitTree(node->letters[i]);
	}
}

void CompTree::splitNode(Node<string>* node, int index) {
	Node<string>* help = new Node<string>;
	help->value = node->value.substr(index);
	node->value = node->value.substr(0, index);
	help->end = node->end;
	help->count = node->count;
	for (int i = 0; i < 26; ++i) {
		help->letters[i] = node->letters[i];
		node->letters[i] = nullptr;
	}
	node->count = 0;
	node->end = false;
	node->letters[help->value[0] - 'a'] = help;
}

void CompTree::splitTree() {
	splitTree(root);
}


int main()
{
	setlocale(LC_ALL, "rus");
	CompTree tree;

	cout << "--- ЭТАП 1: Построение дерева ---" << endl;

	cout << "\n1. Вставляем 'test'..." << endl;
	tree.insert("test");
	tree.print();

	cout << "\n2. Вставляем 'team'. Должен произойти split узла 'test'." << endl;
	tree.insert("team");
	tree.print();

	cout << "\n3. Вставляем 'toast'. Должен произойти split узла 't'." << endl;
	tree.insert("toast");
	tree.print();

	cout << "\n4. Вставляем 'tester'. Это создаст новую ветку от 'test'." << endl;
	tree.insert("tester");
	tree.print();

	cout << "\n\n--- ЭТАП 2: Удаление и Сжатие ---" << endl;
	cout << "Текущее состояние дерева:" << endl;
	tree.print();

	cout << "\n1. Удаляем 'tester'. Узел 'test' теперь имеет одного потомка ('er'), но сам является концом слова." << endl;
	cout << "Сжатие НЕ должно произойти, так как 'test' - это валидное слово." << endl;
	tree.remove("tester"); // Удаляем слово
	tree.print();
	cout << "\n(Для демонстрации) Теперь представим, что 'test' не является словом и вызовем compress()." << endl;
	// Чтобы это сделать, можем просто удалить 'test'
	tree.remove("test");
	cout << "После удаления 'test' узел 'te' становится кандидатом на сжатие." << endl;
	// В коде remove уже есть логика слияния, поэтому сжатие произойдет автоматически.
	// Но для наглядности можно было бы вызвать tree.compress() если бы remove не делал слияние.
	tree.print();


	cout << "\n2. Удаляем 'team'. Узел 'te' снова становится кандидатом на сжатие." << endl;
	tree.remove("team");
	tree.print();
	// После этого удаления, узел 't' будет иметь двух потомков ('e' и 'oast'),
	// а 'e' будет иметь только одного потомка ('st'). 'e' должен слиться с 'st'.
	// Логика remove в коде уже это обрабатывает. Давайте проверим.
	cout << "Дерево после автоматического сжатия при удалении:" << endl;
	tree.print();

	cout << "\n\n--- ЭТАП 3: Полное Разжатие (splitTree) ---" << endl;
	cout << "Превращаем сжатое дерево в обычное, где каждый узел - одна буква." << endl;
	tree.splitTree();
	tree.print();

	cout << "\n\n--- ЭТАП 4: Поиск слов ---" << endl;
	string word_to_find = "toast";
	int count = tree.search(word_to_find);
	if (count > 0) {
		cout << "Слово '" << word_to_find << "' найдено. Количество: " << count << endl;
	}
	else {
		cout << "Слово '" << word_to_find << "' не найдено." << endl;
	}

	word_to_find = "team";
	count = tree.search(word_to_find);
	if (count > 0) {
		cout << "Слово '" << word_to_find << "' найдено. Количество: " << count << endl;
	}
	else {
		cout << "Слово '" << word_to_find << "' не найдено." << endl;
	}

}