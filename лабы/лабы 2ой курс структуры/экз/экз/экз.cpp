#include <iostream>
#include <vector>
#include <string>
#include <iomanip>
using namespace std;

/*
* Приведите содержимое хеш-таблицы, 
  образованной вставками элементов с ключами E A S Y Q U T I O N в указанном порядке в 
  первоначально пустую таблицу размером M = 16, использующую линейное исследование 
  (опробование). Для преобразования k-ой буквы алфавита в число k (A=1, B=2, ...) 
  используйте хеш-функцию h(k) = 11k mod M.

enum class EntryStatus {
    EMPTY, 
    OCCUPIED
};

struct HashEntry {
    char key;
    EntryStatus status;
    HashEntry() : key(' '), status(EntryStatus::EMPTY) {}
};

class LinearProbingHashTable {
    vector<HashEntry> table;
    size_t M;

    int getKey(char key) {
        return key - 'A' + 1;
    }
    size_t hashFunctoin(int k) {
        return (11 * k) % M;
    }
public:
    LinearProbingHashTable(size_t size) : M(size) {
        table.resize(M);
    }

    void insert(char key) {
        int k = getKey(key);
        size_t initial_index = hashFunctoin(k);
        size_t current_index = initial_index;
        cout << "Вставляем " << key << " (k=" << k << "): h(k) = (11*" << k << ") mod 16 = " << initial_index << endl;

        while (true) {
            if (table[current_index].status == EntryStatus::EMPTY) {
                table[current_index].key = key;
                table[current_index].status = EntryStatus::OCCUPIED;
                if (current_index != initial_index) {
                    cout << " -> Коллизия! Найдено свободное место в ячейке " << current_index << endl;
                }
                else {
                    cout << " -> Ячейка " << current_index << " свободна. Вставалено" << endl;
                }
                return; // вставка завершена
            }
            current_index = (current_index + 1) % M; //переход к след ячейке
            if (current_index == initial_index) { // защита от беск цикла, если таблица заполнена
                cout << " ->Ошибка: хеш-таблица заполнена, невозможно вставить " << key << endl;
                return;
            }
        }
    }

    void printTable() const {
        cout << "\n Содержимое хеш-таблицы \n";
        cout << "Индекс: |";
        for (size_t i = 0; i < M; ++i) {
            cout << setw(3) << i << " |";
        }
        cout << endl;
        cout << "--------+"; // разделитель
        for (size_t i = 0; i < M; ++i) {
            cout << "----+";
        }
        cout << endl;

        cout << "  Ключ: |";
        for (size_t i = 0; i < M; ++i) {
            if (table[i].status == EntryStatus::OCCUPIED) {
                cout << setw(3) << table[i].key << " |";
            }
            else {
                cout << "    |";
            }
        }
        cout << endl;
    }
};

int main()
{
    setlocale(LC_ALL, "rus");
    const size_t TABLE_SIZE = 16;
    const string keys_to_insert = "EASYQUTION";
    LinearProbingHashTable hashTable(TABLE_SIZE);
    
    for (char key : keys_to_insert) {
        hashTable.insert(key);
    }
    hashTable.printTable();
}
*/


/*
* 
* Из заданного trie-дерева (10 слов) удалить все слова, которые содержат указанную подстроку.
bool is_alpha(char ch) {
    return (ch >= 'a' && ch <= 'z') || (ch >= 'A' && ch <= 'Z');
}

char to_lower(char ch) {
    if (ch >= 'A' && ch <= 'Z') {
        return ch + ('a' - 'A');
    }
    return ch;
}

struct TrieNode {
    TrieNode* children[26];
    int wordCount;
    bool IsEnd;

    TrieNode() {
        wordCount = 0;
        IsEnd = false;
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

    bool isLeaf(TrieNode* node) {
        for (int i = 0; i < 26; ++i) {
            if (node->children[i]) return false;
        }
        return true;
    }

    bool removeHelper(TrieNode* node, const string& word, int depth) {
        if (!node) return false;

        if (depth == word.size()) {
            if (node->IsEnd) {
                node->IsEnd = false; // не конец слова
                // если нет дрругих слов, проходящих через этот узел, его можно удалить
                if (isLeaf(node)) {
                    return true;
                }
            }
            return false;
        }

        int index = word[depth] - 'a';
        if (!node->children[index]) {
            return false;
        }

        if (removeHelper(node->children[index], word, depth + 1)) {
            delete node->children[index];
            node->children[index] = nullptr;
            // можно ли удалить текущий удакатель после удаления дочернего
            return !node->IsEnd && isLeaf(node);
        }
        return false;
    }

    bool search(const string& word) {
        if (word.empty() || !root) return false;

        TrieNode* node = root;
        for (char ch : word) {
            ch = to_lower(ch);
            int index = ch - 'a';

            if (index < 0 || index >= 26 || !node->children[index]) return false;
            node = node->children[index];
        }
        return node != nullptr && node->IsEnd;
    }

    void collectAllWords(TrieNode* node, string currentWord, vector<string>& words) {
        if (!node) { return; }

        if (node->IsEnd) {
            words.push_back(currentWord);
        }

        for (int i = 0; i < 26; ++i) {
            if (node->children[i]) {
                collectAllWords(node->children[i], currentWord + char('a' + i), words);
            }
        }
    }
public:
    Trie() {
        root = new TrieNode();
    }
    ~Trie() {
        delete root;
    }

    void insert(const string& word) {
        TrieNode* node = root;
        for (char ch : word) {
            ch = to_lower(ch);
            int index = ch - 'a';

            if (index < 0 || index >= 26) continue;

            if (!node->children[index]) {
                node->children[index] = new TrieNode();
            }
            node = node->children[index];
        }
        node->IsEnd = true;
        node->wordCount++;
    }

    void remove(const string& word) {
        if (word.empty() || !root) return;
        string lower_word;
        for (char c : word) lower_word += to_lower(c);
        removeHelper(root, lower_word, 0);
    }

    void printAllWords() {
        vector<string> words;
        collectAllWords(root, "", words);
        if (words.empty()) {
            cout << "Trie is empty" << endl;
            return;
        }
        cout << "Words in Trie: ";
        for (const auto& word : words) {
            cout << word << " ";
        }
        cout << endl;
    }

    void removeWordsWithSubstring(const string& substring) {
        if (substring.empty()) return;

        vector<string> allWords;
        collectAllWords(root, "", allWords);

        vector<string> wordsToDelete;
        for (const string& word: allWords) {
            if (word.find(substring) != std::string::npos) {
                wordsToDelete.push_back(word);
            }
        }

        for (const string& word : wordsToDelete) {
            cout << "Deleting: " << word << endl;
            this->remove(word);
        }
    }

};

int main() {
    setlocale(LC_ALL, "rus");
    Trie trie;

    vector<string> words = { "catalog", "catastophe", "scatter", "bobcat", "cat",
        "dog", "battery", "matter", "house", "catch" };

    for (const string& word : words) { trie.insert(word); }
    trie.printAllWords();
    cout << "-----------------------\n";
    string substring = "cat";
    trie.removeWordsWithSubstring(substring);
    cout << "\n-----------------------\n";
    trie.printAllWords();

}

#include <iostream>
#include <string>
#include <vector>
using namespace std;

bool is_alpha(char ch) {
    return (ch >= 'a' && ch <= 'z') || (ch >= 'A' && ch <= 'Z');
}

char to_lower(char ch) {
    if (ch >= 'A' && ch <= 'Z')
        return ch + ('a' - 'A');
    return ch;
}

struct TrieNode {
    TrieNode* children[26];
    int wordCount;
    bool IsEnd;

    TrieNode() {
        wordCount = 0;
        IsEnd = false;
        for (int i = 0; i < 26; ++i)
            children[i] = nullptr;
    }

    ~TrieNode() {
        for (int i = 0; i < 26; ++i)
            delete children[i];
    }
};

class Trie {
    TrieNode* root;

    bool isLeaf(TrieNode* node) {
        for (int i = 0; i < 26; ++i)
            if (node->children[i]) return false;
        return true;
    }

    void collectWords(TrieNode* node, string current, vector<pair<string, int>>& result) {
        if (!node) return;
        if (node->IsEnd)
            result.push_back({ current, node->wordCount });

        for (int i = 0; i < 26; ++i)
            if (node->children[i])
                collectWords(node->children[i], current + char('a' + i), result);
    }

    bool removeHelper(TrieNode* node, const string& word, int depth) {
        if (!node) return false;
        if (depth == word.size()) {
            if (node->wordCount > 0) {
                node->wordCount--;
                if (node->wordCount == 0)
                    node->IsEnd = false;
            }
            return node->wordCount == 0 && isLeaf(node);
        }

        int index = word[depth] - 'a';
        if (index < 0 || index >= 26 || !node->children[index]) return false;

        if (removeHelper(node->children[index], word, depth + 1)) {
            delete node->children[index];
            node->children[index] = nullptr;
            return node->wordCount == 0 && isLeaf(node);
        }

        return false;
    }

public:
    Trie() {
        root = new TrieNode();
    }

    ~Trie() {
        delete root;
    }

    void insert(const string& word) {
        if (word.empty()) return;

        TrieNode* node = root;
        for (char ch : word) {
            ch = to_lower(ch);
            int index = ch - 'a';
            if (index < 0 || index >= 26) continue;

            if (!node->children[index])
                node->children[index] = new TrieNode();

            node = node->children[index];
        }
        node->wordCount++;
        node->IsEnd = true;
    }

    void remove(const string& word) {
        if (word.empty()) return;
        removeHelper(root, word, 0);
    }

    void printAllWords() {
        vector<pair<string, int>> words;
        collectWords(root, "", words);

        if (words.empty()) {
            cout << "Trie пуст\n";
        }
        else {
            cout << "Слова в Trie:\n";
            for (const auto& [w, c] : words) {
                cout << w;
                if (c > 1) cout << " (" << c << ")";
                cout << endl;
            }
        }
        cout << "-------------------------\n";
    }

    void deleteWordsWithSubstring(const string& substring) {
        vector<pair<string, int>> words;
        collectWords(root, "", words);

        for (auto& [word, count] : words) {
            if (word.find(substring) != string::npos) {
                for (int i = 0; i < count; ++i)
                    remove(word);
            }
        }
    }
};

int main() {
    setlocale(LC_ALL, "rus");

    Trie trie;

    vector<string> words = {
        "apple", "application", "banana", "bandana", "band",
        "can", "candy", "cap", "cape", "capture"
    };

    for (const string& word : words)
        trie.insert(word);

    cout << "До удаления:\n";
    trie.printAllWords();

    string substring;
    cout << "Введите подстроку для удаления слов: ";
    cin >> substring;

    trie.deleteWordsWithSubstring(substring);

    cout << "\nПосле удаления:\n";
    trie.printAllWords();

    return 0;
}
*/

/*
// Вставить в хэш - таблицу с разрешением коллизий методом цепочек ключи 5, 28, 19, 15, 20, 33, 12, 17, 10. 
// Таблица имеет 9 ячеек, а хэш - функция имеет вид h(k) = k mod 9. Вывести таблицу на экран вида ключ - значение.

const int TABLE_SIZE = 9;

class HashTable {
    vector<vector<int>> table;

    int hash(int key) {
        return key % TABLE_SIZE;
    }
public:
    HashTable() {
        table.resize(TABLE_SIZE);
    }

    void insert(int key) {
        int h = hash(key);
        table[h].push_back(key);
    }

    void print() {
        cout << "Хеш-таблица: \n";
        for (int i = 0; i < TABLE_SIZE; ++i) {
            cout << i << ": ";
            for (int key : table[i]) {
                cout << key << " ";
            }
            cout << endl;
        }
    }

    void remove(int key) {
        int index = hash(key);
        auto& chain = table[index];
        auto it = find(chain.begin(), chain.end(), key);
        if (it != chain.end()) {
            chain.erase(it);
        }
    }
};

int main() {
    vector<int> keys = { 5,28,19,15,20,33,12,17,10 };
    HashTable ht;
    for (int key : keys) {
        ht.insert(key);
    }
    ht.print();
    cout << endl;
    ht.remove(10);
    ht.print();
} */

/*
// Для заданного trie-дерева (5 слов) построить 
// trie-дерево, в котором все слова расположены в обратном порядке.

struct TrieNode {
    TrieNode* children[26];
    bool IsEnd;

    TrieNode() {
        IsEnd = false;
        for (int i = 0; i < 26; ++i)
            children[i] = nullptr;
    }

    ~TrieNode() {
        for (int i = 0; i < 26; ++i)
            delete children[i];
    }
};

class Trie {
    TrieNode* root;

    void collectWords(TrieNode* node, string current, vector<string>& result) const {
        if (!node) return;
        if (node->IsEnd)
            result.push_back(current);
        for (int i = 0; i < 26; ++i)
            if (node->children[i])
                collectWords(node->children[i], current + char('a' + i), result);
    }

public:
    Trie() {
        root = new TrieNode();
    }

    ~Trie() {
        delete root;
    }

    void insert(const string& word) {
        TrieNode* node = root;
        for (char ch : word) {
            int index = ch - 'a';
            if (index < 0 || index >= 26) continue; // Защита от символов вне диапазона 'a'-'z'
            if (!node->children[index])
                node->children[index] = new TrieNode();
            node = node->children[index];
        }
        node->IsEnd = true;
    }

    vector<string> getAllWords() const {
        vector<string> words;
        collectWords(root, "", words);
        return words;
    }

    void printAllWords() const {
        vector<string> words = getAllWords();
        if (words.empty()) {
            cout << "Trie empty\n";
            return;
        }
        cout << "Слова в Trie: \n";
        for (const string& w : words) {
            cout << w << endl;
        }
        cout << "------------------------------------\n";
    }
};

Trie buildReversedTrie(const Trie& original) {
    Trie reversedTrie;
    vector<string> words = original.getAllWords(); // Получаем все слова из исходного дерева
    for (string word : words) {
        reverse(word.begin(), word.end()); // Разворачиваем слово
        reversedTrie.insert(word);
    }
    return reversedTrie;
}

int main() {
    setlocale(LC_ALL, "rus");
    Trie trie;
    vector<string> words = { "dog", "cat", "god", "act", "top" };
    for (const string& w : words) {
        trie.insert(w);
    }

    cout << "Исходное trie-дерево: \n";
    trie.printAllWords();

    Trie reversedTrie = buildReversedTrie(trie);

    cout << "Новое trie-дерево (обратные слова):\n";
    reversedTrie.printAllWords();
} */

/*
*  Вставить в хэш-таблицу с открытой адресацией ключи 5, 28, 19, 15, 20, 33, 12, 17, 10. 
   Таблица имеет 9 ячеек, а хэш-функция имеет вид h(k) = k mod 9. Вывести таблицу на экран вида ключ-значение.
// Тип таблицы: Хэш-таблица с открытой адресацией.
// Размер таблицы : 9 ячеек(индексы от 0 до 8).
// Хэш - функция : h(k) = k mod 9.
// Метод разрешения коллизий : Поскольку метод не указан, будем использовать самый 
// стандартный — линейное пробирование.Это означает, что при коллизии(когда ячейка уже занята), 
// мы просто ищем следующую свободную ячейку по порядку(index + 1, index + 2, и т.д., с зацикливанием в начало таблицы).
// Ключи для вставки(в заданном порядке) : 5, 28, 19, 15, 20, 33, 12, 17, 10.

enum class EntryStatus { EMPTY, OCCUPIED };

struct HashEntry {
    int key;
    EntryStatus status;
    HashEntry() : key(-1), status(EntryStatus::EMPTY) {}
};

class HashTable {
    vector<HashEntry> table;
    int M;

    int hash(int k) { return k % M; }
public:
    HashTable(int size) : M(size) {
        table.resize(M);
    }

    void insert(int key) {
        int h = hash(key);
        int index = h;

        while (table[index].status == EntryStatus::OCCUPIED) {
            index = (index + 1) % M;
            if (index == h) {
                cout << "Ошибка: таблица заполнена!\n";
                return;
            }
        }
        table[index].key = key;
        table[index].status = EntryStatus::OCCUPIED;
    }

    void print() {
        cout << "Хеш-таблица: \n";
        cout << "Индекс | Ключ\n";
        cout << "---------------\n";
        for (int i = 0; i < M; ++i) {
            cout << setw(6) << i << " | ";
            if (table[i].status == EntryStatus::OCCUPIED) {
                cout << table[i].key << endl;
            }
            else {
                cout << "пусто\n";
            }
        }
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
} */

/*
// Составьте хеш-таблицу- закрытой адресации (метод цепочек), содержащую буквы 
// и количество их вхождений во введенной строке. Вывести таблицу на экран. Осуществить поиск 
// введенной буквы в хеш-таблице.

const int M = 26;

struct HashNode {
    char key;
    int count;
};

class HashTable {
    vector<HashNode> table[M];

    int hash(char c) {
        return c % M;
    }
public:
    void insert(char c) {
        c = tolower(c);
        int h = hash(c);
        for (auto& node : table[h]) {
            if (node.key == c) {
                node.count++;
                return;
            }
        }
        table[h].push_back({ c,1 });
    }

    void search(char key) {
        key = tolower(key);
        int index = hash(key);
        for (const auto& node : table[index]) {
            if (node.key == key) {
                cout << "\nБуква " << key << " найдена ( " << node.count << " )\n";
                return;
            }
        }
        cout << "Буква " << key << " не найдена \n";
    }

    void print() {
        cout << "Хеш-таблица (метод цепочек): \n";
        for (int i = 0; i < M; ++i) {
            cout << "[" << i << "]: ";
            for (const auto& node : table[i]) {
                cout << node.key << " (" << node.count << ") ";
            }
            cout << endl;
        }
    }

    int get(char c) {
        int h = hash(c);
        for (const auto& entry : table[h]) {
            if (entry.key == c) return entry.count;
        }
        return 0;
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    HashTable ht;
    string input;
    cout << "Введите строку: ";
    getline(cin, input);
    for (char c : input) {
        if (isalpha(c)) {
            c = tolower(c);
            ht.insert(c);
        }
    }
    ht.print();
    char ch;
    cout << "Введите букву для поиска ";
    cin >> ch;
    if (isalpha(ch)) {
        ch = tolower(ch);
        int count = ht.get(ch);
        if (count > 0) {
            cout << "Буква " << ch << " встречается " << count << " раз\n";
        }
        else {
            cout << "Буква " << ch << " не найдена \n";
        }
    }
    else {
        cout << "Это не буква\n";
    }
} */


//  ФАЙЛ ОЛЕГА ------------------------------------------------------------------------------------------------------------------------------

// Задача 1.
// Вставить в хеш - таблицу с открытой адресацией ключи : 7, 24, 18, 12, 30, 41, 9, 22, 14.
// Размер таблицы : 9 ячеек, хеш - функция : h(k) = k mod 9.
// Вывести таблицу в формате ключ - значение.
/*
enum class EntryStatus { EMPTY, OCCUPIED };

struct HashEntry {
    int key;
    EntryStatus status;
    HashEntry() : key(-1), status(EntryStatus::EMPTY) {}
};

class HashTable {
    vector<HashEntry> table;
    int M;

    int hashFunction(int key) {
        return key % M;
    }
public:
    HashTable(int size) : M(size) {
        table.resize(M);
    }

    void insert(int key) {
        int h = hashFunction(key);
        for (int i = 0; i < M; ++i) {
            int idx = (h + i) % M;
            if (table[idx].status == EntryStatus::EMPTY) {
                table[idx].key = key;
                table[idx].status = EntryStatus::OCCUPIED;
                return;
            }
        }
        cout << "Таблица заполнена ";
    }

    void remove(int key) {
        int index = hashFunction(key);
        for (int i = 0; i < M; ++i) {
            int idx = (index + i) % M;
            if (table[idx].status == EntryStatus::EMPTY) return;
            if (table[idx].status == EntryStatus::OCCUPIED && table[idx].key == key) {
                table[idx].status = EntryStatus::EMPTY;
                table[idx].key = -1;
                return;
            }
        }
    }

    void print() {
        cout << "\nОткрытая адресация\n";
        for (int i = 0; i < M; ++i) {
            cout << i << ": ";
            if (table[i].status == EntryStatus::OCCUPIED) {
                cout << table[i].key;
            }
            else {
                cout << "пусто ";
            }
            cout << endl;
        }
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    HashTable ht(9);
    vector<int> key = { 7, 24, 18, 12, 30, 41, 9, 22, 14 };
    for (int k : key) {
        ht.insert(k);
    }
    ht.print();
}

// Задача 2.
// Вставить в хеш - таблицу(размер 11) ключи: 34, 5, 16, 27, 8, 39, 20, 11, 42.
// Хеш - функция : h(k) = k mod 11. Использовать линейное пробирование.Вывести таблицу.

enum class EntryStatus { EMPTY, OCCUPIED};

struct HashNode {
    int key;
    EntryStatus status;
    HashNode() : key(-1), status(EntryStatus::EMPTY) {}
};

class HashTable {
    vector<HashNode> table;
    int M;

    int hash(int key) { return key % M; }
public:
    HashTable(int size) : M(size) {
        table.resize(M);
    }

    void insert(int key) {
        int index = hash(key);
        for (int i = 0; i < M; ++i) {
            int idx = (index + i) % M;
            if (table[idx].status == EntryStatus::EMPTY) {
                table[idx].status = EntryStatus::OCCUPIED;
                table[idx].key = key;
                return;
            }
        }
        cout << "Таблица заполнена ";
    }

    void print() {
        cout << "Хеш-таблица: \n";
        for (int i = 0; i < M; ++i) {
            cout << i << ": ";
            if (table[i].status == EntryStatus::OCCUPIED) {
                cout << table[i].key;
            }
            else {
                cout << "пусто ";
            }
            cout << endl;
        }
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    HashTable ht(11);
    vector<int> key = { 34, 5, 16, 27, 8, 39, 20, 11, 42 };
    for (int k : key) {
        ht.insert(k);
    }
    ht.print();
}

// Задача 3.
// Даны ключи : 50, 21, 32, 14, 65, 8, 47, 29, 90.
// Размер таблицы : 10, хеш - функция : h(k) = k mod 10, метод разрешения коллизий — квадратичное
// пробирование.Вывести таблицу.

enum class EntryStatus { EMPTY, OCCUPIED };

struct HashNode {
    int key;
    EntryStatus status;
    HashNode() : key(-1), status(EntryStatus::EMPTY) {}
};

class HashTable {
    vector<HashNode> table;
    int M;

    int hash(int key) { return key % M; }
public:
    HashTable(int size) : M(size) {
        table.resize(M);
    }

    void insert(int key) {
        int index = hash(key);
        for (int i = 0; i < M; ++i) {
            int idx = (index + i * i) % M;
            if (table[idx].status == EntryStatus::EMPTY) {
                table[idx].status = EntryStatus::OCCUPIED;
                table[idx].key = key;
                return;
            }
        }
    }

    void print() {
        cout << "Таблица: \n";
        for (int i = 0; i < M; ++i) {
            cout << i << ": ";
            if (table[i].status == EntryStatus::OCCUPIED) {
                cout << table[i].key;
            }
            else {
                cout << "пусто ";
            }
            cout << endl;
        }
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    HashTable ht(10);
    vector<int> key = { 50, 21, 32, 14, 65, 8, 47, 29, 90 };
    for (int k : key) {
        ht.insert(k);
    }
    ht.print();
} 

// Задача 6.
// Построить хеш - таблицу(метод цепочек) для строки : "программирование".
// Хеш - функция : h(c) = (код буквы) mod 7.
// Вывести таблицу в формате буква → количество вхождений.

struct HashNode {
    char key;
    int count;
};

class HashTable {
    vector<vector<HashNode>> table;
    int M;

    int hash(char c) { return (unsigned)c % M; }
public:
    HashTable(int size) : M(size) {
        table.resize(M);    
    }

    void insert(char key) {
        int h = hash(key); // ячейка
        for (auto& node : table[h]) {
            if (node.key == key) {
                node.count++;
                return;
            }
        }
        table[h].push_back({ key,1 });
    }

    void print() {
        cout << "\nМетод цепочек\n";
        for (int i = 0; i < M; ++i) {
            cout << i << ": ";
            if (table[i].empty()) {
                cout << "[пусто]\n";
            }
            else {
                for (const auto& node : table[i]) {
                    cout << node.key << " (" << node.count << ") ";
                }
                cout << endl;
            }
        }

        cout << "Частота 'Буква -> Количество'\n";
        cout << "---------------------------------------\n";
        for (int i = 0; i < M; ++i) {
            for (const auto& node : table[i]) {
                cout << "'" << node.key << "' -> " << node.count << endl;
            }
        }
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    HashTable ht(7);
    string text = "программирование";
    for (char c : text) {
        ht.insert(c);
    }
    ht.print();
}

// Дана строка : "хэш-таблица".Построить хеш - таблицу(размер 5), где ключи — символы, а значения
// — их частоты.
// Хеш - функция : h(c) = (код буквы) mod 5. Вывести таблицу и найти частоту символа 'а'.

struct HashNode {
    char key;
    int count;
};

class HashTable {
    vector<vector<HashNode>> table;
    int M;

    int hash(int c) { return (unsigned)c % M; }
public:
    HashTable(int size) : M(size) {
        table.resize(M);
    }

    void insert(char key) {
        int h = hash(key); // ячейка
        for (auto& node : table[h]) {
            if (node.key == key) {
                node.count++;
                return;
            }
        }
        table[h].push_back({ key, 1 });
    }

    void print() {
        cout << "хеш-таблица \n";
        for (int i = 0; i < M; ++i) {
            cout << i << ": ";
            if (table[i].empty()) {
                cout << "[пусто]\n";
            }
            else {
                for (const auto& node : table[i]) {
                    cout << "-> (" << node.key << ", " << node.count << ") ";
                }
                cout << endl;
            }
        }
        cout << "-----------------------------------------------------\n";
    }

    int getFrequency(char key) {
        int h = hash(key);
        for (const auto& node : table[h]) {
            if (node.key == key) {
                return node.count;
            }
        }
        return 0;
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    string text = "хэш-таблица";
    HashTable ht(5);
    for (char c : text) {
        ht.insert(c);
    }
    ht.print();
    char ch = 'а';
    int f = ht.getFrequency(ch);
    cout << "\nПоиск частоты символа " << ch << ":\n";
    if (f > 0) {
        cout << "Символ " << ch << "встречается " << f << " раз\n";
    }
    else {
        cout << "Не найден\n";
    }
}

// Построить хеш - таблицу(метод цепочек) для слов : "яблоко", "груша", "банан", "яблоко",
// "апельсин", "груша".
// Хеш - функция : h(s) = (длина слова) mod 4. Вывести таблицу и найти количество вхождений слова
// "яблоко".

struct HashNode {
    string key;
    int count;
};

class HashTable {
    vector<vector<HashNode>> table;
    int M;

    int hash(const string& s) { return s.length() % 4; }
public:
    HashTable(int size) : M(size) {
        table.resize(M);
    }

    void insert(const string& key) {
        int h = hash(key);
        for (auto& node : table[h]) {
            if (node.key == key) {
                node.count++;
                return;
            }
        }
        table[h].push_back({ key,1 });
    }

    void print() {
        cout << "хеш-таблица\n";
        for (int i = 0; i < M; ++i) {
            cout << i << ": ";
            if (table[i].empty()) {
                cout << "[пусто]\n";
            }
            else {
                for (const auto& node : table[i]) {
                    cout << "-> ('" << node.key << "', " << node.count << ") ";
                }
                cout << endl;
            }
        }
        cout << "-------------------------------\n";
    }

    int getF(const string& key) {
        int h = hash(key);
        for (const auto& node : table[h]) {
            if (node.key == key) {
                return node.count;
            }
        }
        return 0;
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    HashTable ht(4);
    vector<string> words = { "яблоко", "груша", "банан", "яблоко", "апельсин", "груша" };
    for (const string& word : words) {
        ht.insert(word);
    }
    ht.print();
    string wordFind = "яблоко";
    int count = ht.getF(wordFind);
    cout << "Поиск слова " << wordFind << endl;
    if (count > 0) {
        cout << "Слово " << wordFind << " встречается " << count << " раз\n";
    }
    else {
        cout << "Слова нет ";
    }
}

// 1. Удаление слов по префиксу
// Из заданного trie - дерева(8 слов) удалить все слова, которые начинаются с
// указанного префикса.

struct TrieNode {
    TrieNode* children[26];
    int wordCount;

    TrieNode() {
        wordCount = 0;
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

    void collectWords(TrieNode* node, const string& currentPrefix, vector<string>& words) const {
        if (!node) return;

        if (node->wordCount > 0) {
            words.push_back(currentPrefix);
        }

        for (int i = 0; i < 26; ++i) {
            if (node->children[i]) {
                collectWords(node->children[i], currentPrefix + char('a' + i), words);
            }
        }
    }
public:
    Trie() {
        root = new TrieNode();
    }
    ~Trie() {
        delete root;
    }
    void insert(const string& word) {
        TrieNode* node = root;
        for (char ch : word) {
            int index = ch - 'a';
            if (index < 0 || index>=26) continue;
            if (!node->children[index]) {
                node->children[index] = new TrieNode();
            }
            node = node->children[index];
        }
        node->wordCount++;
    }
    void removeByPrefix(const string& prefix) {
        if (prefix.empty()) {
            cout << "Префикс не может быть пустым \n";
            return;
        }
        TrieNode* parentNode = root;
        TrieNode* currentNode = root;
        // 1. находим узел, где заканчивается префикс (currentNode)
        //    и его родителя (parentNode)
        for (int i = 0; i < prefix.length(); ++i) {
            int index = prefix[i] - 'a';
            if (!currentNode->children[index]) {
                cout << "Префикс " << prefix << " не найден \n";
                return;
            }
            parentNode = currentNode;
            currentNode = currentNode->children[index];
        }
        // 2. Отсекаем дерево
        int lastCharIndex = prefix.back() - 'a';
        parentNode->children[lastCharIndex] = nullptr;
        // 3. Удаляем корень отсеченного поддерева
        delete currentNode;
    }

    void print() {
        vector<string> words;
        collectWords(root, "", words);
        cout << "\n--- Слова в Trie ---\n";
        if (words.empty()) {
            cout << "Дерево пусто\n";
        }
        else {
            for (const string& word : words) {
                cout << word << endl;
            }
        }
        cout << "-------------------------\n";
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    Trie trie;
    vector<string> words = { "apple", "apply", "application", "apricot",
                              "ball", "bat", "cat", "car" };
    for (const string& word : words) {
        trie.insert(word);
    }
    cout << "Исходное дерево\n";
    trie.print();
    string prefix;
    cout << "\nВведите префикс для удаления слов: ";
    cin >> prefix;
    trie.removeByPrefix(prefix);
    cout << "Итоговое дерево\n";
    trie.print();
} 

// 2. Подсчѐт слов с заданным суффиксом
// Для заданного trie - дерева(12 слов) определить количество слов,
// заканчивающихся на указанный суффикс.

//struct TrieNode {
//    TrieNode* children[26];
//    int wordCount;
//
//    TrieNode() {
//        wordCount = 0;
//        for (int i = 0; i < 26; ++i) {
//            children[i] = nullptr;
//        }
//    }
//    ~TrieNode() {
//        for (int i = 0; i < 26; ++i) {
//            delete children[i];
//        }
//    }
//};
//
//class Trie {
//    TrieNode* root;
//
//    bool isLeaf(TrieNode* node) {
//        for (int i = 0; i < 26; i++) {
//            if (node->children[i]) return false;
//        }
//        return true;
//    }
//
//    void collectWords(TrieNode* node, string current, vector<string>& result) {
//        if (!node) return;
//        if (node->wordCount == 0) {
//            result.push_back({ current, node->wordCount });
//        }
//        for (int i = 0; i < 26; ++i) {
//            if (node->children[i]) {
//                collectWords(node->children[i], current + char('a' + i), result);
//            }
//        }
//    }
//
//    bool removeHelper(TrieNode* node, const string& word, int depth) {
//        if (!node) return false;
//        if (depth == word.size()) {
//            if (node->wordCount > 0) {
//                node->wordCount--;
//            }
//            return node->wordCount == 0 && isLeaf(node);
//        }
//        int index = tolower(word[depth]) - 'a';
//        if (!node->children[index]) return false;
//
//        if (removeHelper(node->children[index], word, depth + 1)) {
//            delete node->children[index];
//            node->children[index]=nullptr;
//            return node->wordCount == 0 && isLeaf(node);
//        }
//        return false;
//    }
//public:
//    Trie() {
//        root = new TrieNode();
//    }
//    ~Trie() { delete root; }
//
//    void insert(const string& word) {
//        TrieNode* node = root;
//        for (char ch : word) {
//            int index = ch - 'a';
//            if (index < 0 || index >= 26) continue;
//            if (!node->children[index]) {
//                node->children[index] = new TrieNode();
//            }
//            node = node->children[index];
//        }
//        node->wordCount++;
//    }
//
//    void remove(const string& word) {
//        if (!word.empty()) {
//            removeHelper(root, word, 0);
//        }
//    }
//
//    int countWords(const string& suffix) {
//        // 1. Ищем узел, соответствующий концу "обратного" суффикса (префикса)
//        TrieNode* node = root;
//        string reserse_suf = suffix;
//        reverse(reserse_suf.begin(), reserse_suf.end());
//
//        for (char ch : reserse_suf) {
//            int index = ch - 'a';
//            if (!node->children[index]) {
//                return 0; // Такого префикса (суффикса) нет
//            }
//            node = node->children[index];
//        }
//        // 2. Считаем все слова в поддереве, начинающемся с этого узла
//        return countWords(node);
//    }
//
//    void print() {
//
//    }
//};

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

    void countWords(TrieNode* node, int& count) {
        if (!node) return;
        if (node->isEnd) ++count;
        for (int i = 0; i < 26; ++i) {
            countWords(node->children[i], count);
        }
    }

    void collectWords(TrieNode* node, string current, vector<string>& result) {
        if (!node) return;
        if (node->isEnd)
            result.push_back(current);
        for (int i = 0; i < 26; ++i) {
            if (node->children[i]) {
                char ch = 'a' + i;
                collectWords(node->children[i], current + ch, result);
            }
        }
    }
public:
    Trie() {
        root = new TrieNode();
    }
    ~Trie() { delete root; }

    void insert(const string& word) {
        TrieNode* node = root;
        for (char ch : word) {
            int index = ch - 'a';
            if (index < 0 || index >= 26) continue;
            if (!node->children[index]) {
                node->children[index] = new TrieNode();
            }
            node = node->children[index];
        }
        node->isEnd=true;
    }

    int countWordsSuff(const string& suffix) {
        // 1. Ищем узел, соответствующий концу "обратного" суффикса (префикса)
        TrieNode* node = root;
        string reserse_suf = suffix;
        reverse(reserse_suf.begin(), reserse_suf.end());

        for (char ch : reserse_suf) {
            int index = ch - 'a';
            if (!node->children[index]) {
                return 0; // Такого префикса (суффикса) нет
            }
            node = node->children[index];
        }
        // 2. Считаем все слова в поддереве, начинающемся с этого узла
        int count = 0;
        countWords(node, count);
        return count;
    }

    void print() {
        vector<string> all;
        collectWords(root, "", all);
        for (string w : all)
            cout << w << "\n";
    }
};

Trie buildReversedTrie(const vector<string>& words) {
    Trie rev;
    for (string word : words) {
        reverse(word.begin(), word.end());
        rev.insert(word);
    }
    return rev;
}

int main() {
    vector<string> words = { "apple", "people", "simple", "sample",
        "trample", "example", "temple", "ripple",
        "triple", "maple", "purple", "staple" };
    Trie revTrie = buildReversedTrie(words);
    string suffix;
    cout << "Введите суффикс: ";
    cin >> suffix;
    int count = revTrie.countWordsSuff(suffix);
    cout << "Количество слов, заканчивающихся на " << suffix << ": " << count << endl;
}



/*Дана строка: "hello world". Построить хеш-таблицу (размер 6), где ключи — символы, а значения —
их позиции в строке (индексы).
Хеш-функция: h(c) = (код буквы) mod 6. Вывести таблицу и найти позиции символа 'l'. */
/*
struct HashNode {
    char key;
    vector<int> position;
};

class HashTable {
    vector<vector<HashNode>> table;
    int M;

    int hash(char key) { return key % M; }
public:
    HashTable(int size) : M(size) {
        table.resize(M);
    }
    void insert(char key, int index) {
        int h = hash(key);
        for (auto& node : table[h]) {
            if (node.key == key);
            node.position.push_back(index);
            return;
        }
        table[h].push_back({ key, {index} });
    }
    vector<int> getIndex(char key) {
        int h = hash(key);
        for (const auto& node : table[h]) {
            if (node.key == key) {
                return node.position;
            }
        }
        return {};
    }
    void print() {
        cout << "--- Таблица ---\n";
        for (int i = 0; i < M; ++i) {
            cout << i << ": ";
            if (table[i].empty()) {
                cout << "[пусто]";
            }
            else {
                for (const auto& node : table[i]) {
                    cout << node.key << " (position: ";
                    for (int pos : node.position) {
                        cout << pos << " ";
                    }
                    cout << " ) ";
                }
            }
            cout << endl;
        }
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    HashTable ht(6);
    string text = "hello world";
    for (int i = 0; i < text.size(); ++i) {
        ht.insert(text[i], i);
    }
    ht.print();
    char charFind = 'l';
    vector<int> possitions = ht.getIndex(charFind);
    cout << "Символ " << charFind << " найден на позициях: ";
    for (int i = 0; i < possitions.size(); ++i) {
        cout << possitions[i] << " ";
    }

} 

// 3. Поиск самых длинных слов
// Найти все самые длинные слова(максимальной длины) в заданном trie - дереве
// (15 слов).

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

    void collectLongestWords(TrieNode* node, string current, vector<string>& longestWords, int& maxLen) {
        if (!node) return;

        if (node->isEnd) {
            if (current.length() > maxLen) {
                maxLen = current.length();
                longestWords.clear();
                longestWords.push_back(current);
            }
            else if (current.length() == maxLen) {
                longestWords.push_back(current);
            }
        }
        for (int i = 0; i < 26; ++i) {
            if (node->children[i]) {
                char ch = 'a' + i;
                collectLongestWords(node->children[i], current + ch, longestWords, maxLen);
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
            if (!node->children[index]) {
                node->children[index] = new TrieNode();
            }
            node = node->children[index];
        }
        node->isEnd = true;
    }

    vector<string> findLongestWords() {
        vector<string> result;
        int maxLen = 0;
        collectLongestWords(root, "", result, maxLen);
        return result;
    }
};

int main() {
    vector<string> words = { "apple", "banana", "pineapple", "grapefruit", "peach", "plum", "watermelon",
        "strawberry", "blueberry", "blackberry", "kiwi", "mango", "apricot", "cherry", "raspberry" };
    Trie trie;
    for (const string& word : words) {
        trie.insert(word);
    }
    vector<string> longestWords = trie.findLongestWords();
    cout << "Самые длинные слова в дереве: \n";
    for (const string& word : longestWords) {
        cout << word << "\n";
    }
} 

// 4. Объединение двух trie - деревьев
// Даны два trie - дерева(по 7 слов каждое).Построить новое trie - дерево,
// содержащее все слова из обоих деревьев.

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
        if (node->isEnd) words.push_back(current);
        for (int i = 0; i < 26; ++i) {
            if (node->children[i]) {
                collectWords(node->children[i], current + char('a' + i), words);
            }
        }
    }
public:
    Trie() {
        root = new TrieNode();
    }
    ~Trie() {
        delete root;
    }

    vector<string> getAllWords() const {
        vector<string> words;
        collectWords(root, "", words);
        return words;
    }

    void insert(const string& word) {
        TrieNode* node = root;
        for (char ch : word) {
            int index = ch - 'a';
            if (index < 0 || index >= 26) continue;
            if (!node->children[index]) {
                node->children[index] = new TrieNode;
            }
            node = node->children[index];
        }
        node->isEnd = true;
    }

    void print() {
        vector<string> words = getAllWords();
        if (words.empty()) {
            cout << "Дерево пусто\n";
        }
        else {
            for (const string& word : words) {
                cout << "- " << word << endl;
            }
        }
    }

};

Trie mergeTrie(const Trie& trie1, const Trie& trie2) {
    Trie mergedTrie;
    vector<string> words1 = trie1.getAllWords();
    for (const string& word : words1) {
        mergedTrie.insert(word);
    }
    vector<string> words2 = trie2.getAllWords();
    for (const string& word : words2) {
        mergedTrie.insert(word);
    }
    return mergedTrie;
}

int main() {
    setlocale(LC_ALL, "rus");
    Trie trie1;
    vector<string> words1 = { "apple", "apply", "art", "ball", "bat", "bed", "cat" };
    for (const string& word : words1) {
        trie1.insert(word);
    }
    Trie trie2;
    vector<string> words2 = { "apple", "car", "cart", "dog", "door", "bed", "bee" };
    for (const string& word : words2) {
        trie2.insert(word);
    }
    cout << "Первый Trie\n";
    trie1.print();
    cout << "\nВторой Trie\n";
    trie2.print();
    Trie mergedTrie = mergeTrie(trie1, trie2);
    cout << "\nОбъединённый Trie\n";
    mergedTrie.print();
} 

// 5. Фильтрация слов по длине
// Из заданного trie - дерева(10 слов) удалить все слова, длина которых меньше
// указанного числа k.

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
    bool isLeaf() const {
        for (int i = 0; i < 26; ++i) {
            if (children[i]) return false;
        }
        return true;
    }
};

class Trie {
    TrieNode* root;

    void collectWords(TrieNode* node, string current, vector<string>& words) const {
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

    bool removeHelper(TrieNode* node, const string& word, int depth) {
        if (!node) return false;
        if (depth == word.length()) { 
            if (!node->isEnd) return false; // слова нет

            node->isEnd = false; // удаляем
            return node->isLeaf(); // Сообщаем родителю, можно ли удалить этот узел
        }
        // Рекурсивный спуск
        int index = word[depth] - 'a';
        if (!node->children[index]) return false; // Слова нет в дереве

        if (removeHelper(node->children[index], word, depth + 1)) {
            delete node->children[index]; //  удаляем из памяти дочерний узел
            node->children[index] = nullptr; // обнуяем указатель дочернего узла
            // Можно ли удалить текущий узел?
            return !node->isEnd && node->isLeaf();
        }
        return false;  // По умолчанию ничего удалять не надо
    }
public:
    Trie() {
        root = new TrieNode();
    }
    ~Trie() {
        delete root;
    }
    void insert(const string& word) {
        TrieNode* node = root;
        for (char ch : word) {
            int idx = ch - 'a';
            if (idx < 0 || idx >= 26) continue;
            if (!node->children[idx]) {
                node->children[idx] = new TrieNode();
            }
            node = node->children[idx];
        }
        node->isEnd = true;
    }
    void remove(const string& word) {
        removeHelper(root, word, 0);
    }
    vector<string> getAllWords() const {
        vector<string> words;
        collectWords(root, "", words);
        return words;
    }
    void removeShort(int K) {
        vector<string> allWords = getAllWords();
        for (const string& word : allWords) {
            if (word.length() < K) {
                remove(word);
            }
        }
    }
    void print() {
        vector<string> words = getAllWords();
        cout << "Слова в дереве: \n";
        for (const string& word : words) {
            cout << word << "\n";
        }
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    Trie trie;
    vector<string> words = { "a", "it", "cat", "dog", "car",
        "house", "apple", "banana",
        "computer", "science" };
    for (const string& word : words) {
        trie.insert(word);
    }
    trie.print();
    int k;
    cout << "Введите минимальную длину слова k ";
    cin >> k;
    trie.removeShort(k);
    cout << endl;
    trie.print();
} 

// 6. Поиск палиндромов
// Для заданного trie - дерева(9 слов) найти все слова, которые являются
// палиндромами.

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
        for (int i = 0; i < 26; ++i) {
            if (node->children[i]) {
                collectWords(node->children[i], current + char('a' + i), words);
            }
        }
    }
    bool isPalindrome(const string& word) const {
        int l=0, r = word.length() - 1;
        while (l < r) {
            if (word[l] != word[r]) return false;
            ++l; --r;
        }
        return true;
    }
public:
    Trie() {
        root = new TrieNode();
    }
    ~Trie() {
        delete root;
    }
    void insert(const string& word) {
        TrieNode* node = root;
        for (char ch : word) {
            int idx = ch - 'a';
            if (idx < 0 || idx >= 26) continue;
            if (!node->children[idx]) {
                node->children[idx] = new TrieNode();
            }
            node = node->children[idx];
        }
        node->isEnd = true;
    }
    vector<string> getPalindromes() const {
        vector<string> allWords;
        collectWords(root, "", allWords);
        vector<string> result;
        for (const string& word : allWords) {
            if (isPalindrome(word)) {
                result.push_back(word);
            }
        }
        return result;
    }
    void printPalindromes() const {
        vector<string> pals = getPalindromes();
        cout << "Палиндромы в дереве:\n";
        for (const string& word : pals) {
            cout << word << "\n";
        }
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    Trie trie;
    vector<string> words = { "level", "radar", "world", "madam", "hello",
        "noon", "deed", "apple", "civic" };
    for (const string& word : words) {
        trie.insert(word);
    }
    trie.printPalindromes();
} 

// 7. Построение trie - дерева из подстрок
// Дано trie - дерево(6 слов).Построить новое trie - дерево, содержащее все
// возможные подстроки исходных слов.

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
        for (int i = 0; i < 26; ++i) {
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
            if (!node->children[index]) {
                node->children[index] = new TrieNode();
            }
            node = node->children[index];
        }
        node->isEnd = true;
    }

    vector<string> getAllWords() const {
        vector<string> words;
        collectWords(root, "", words);
        return words;
    }
    void print() {
        vector<string> words = getAllWords();
        cout << "Слова в дереве: \n";
        for (const string& word : words) {
            cout << word << "\n";
        }
    }
};

Trie buildSubstringTrie(const Trie& original) {
    Trie result;
    vector<string> words = original.getAllWords();
    for (const string& word : words) {
        for (int i = 0; i < word.size(); ++i) {
            string suffix = word.substr(i);
            result.insert(suffix);
        }
    }
    return result;
}

int main() {
    Trie base;
    vector<string> words = { "apple", "pen", "pine", "pie", "line", "open" };
    for (const string& word : words) {
        base.insert(word);
    }
    Trie substrTrie = buildSubstringTrie(base);
    cout << "-------------------\n";
    substrTrie.print();
} 

// 8. Автодополнение с ограничением
// Для заданного trie - дерева(11 слов) и префикса найти все слова, начинающиеся с
// этого префикса, но не длиннее L символов.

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

    void collectWords(TrieNode* node, string current,int maxLength, vector<string>& words) const {
        if (!node || current.length()>maxLength) return; // Эффективное отсечение веток, которые уже слишком длинные
        if (node->isEnd && current.length() <= maxLength) { // Если узел - конец слова и его длина в пределах лимита
            words.push_back(current);
        }
        for (int i = 0; i < 26; ++i) {
            if (node->children[i]) {
                collectWords(node->children[i], current + char('a' + i), maxLength, words);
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
            if (!node->children[index]) {
                node->children[index] = new TrieNode();
            }
            node = node->children[index];
        }
        node->isEnd = true;
    }

    vector<string> autocompleteWithLimit(const string& prefix, int maxLength) {
        // 1. Начинаем с самого верха дерева (с корня)
        TrieNode* node = root;
        // Сначала находим узел, где заканчивается префикс
        for (char ch : prefix) {
            int index = ch - 'a';
            if (index < 0 || index >= 26 || !node->children[index]) { // Если на каком-то шаге пути нет
                return {}; // Префикс не найден, возвращаем пустой вектор
            }
            node = node->children[index]; // Если путь есть, переходим к следующему узлу
        }
        vector<string> result;
        // 3. Подготовка к сбору
    // Если мы успешно прошли весь цикл, 'node' теперь указывает на узел,
    // где заканчивается наш префикс (например, на узел 'p' для префикса "ap").
        collectWords(node, prefix, maxLength, result);
        return result;
    }

    void print() {
        vector<string> words = autocompleteWithLimit("", 100);
        for (const string& word : words) {
            cout << word << "\n";
        }
    }
};

int main() {
    Trie trie;
    vector<string> words = { "apple", "applet", "apricot", "ape", "apex", "ant", "angle", "bat", "banana", "band", "ball" };
    for (const string& word : words) {
        trie.insert(word);
    }
    string prefix;
    int maxLen;
    cout << "Введите префикс: ";
    cin >> prefix;
    cout << "Максимальная длина слова: ";
    cin >> maxLen;

    vector<string> result = trie.autocompleteWithLimit(prefix, maxLen);
    cout << "Подходящие слова: \n";
    for (const string& word : result) {
        cout << word << "\n";
    } 
} 

// Задача 4.
// Построить хеш - таблицу(размер 7) для ключей : 3, 10, 17, 24, 31, 38, 45.
// Хеш - функция : h(k) = k mod 7, двойное хеширование с h2(k) = 5 - (k mod 5).Вывести таблицу.

enum class EntryStatus { EMPTY, OCCUPIED };

struct HashNode
{
    int key;
    EntryStatus status;
    HashNode() : key(-1), status(EntryStatus::EMPTY) {}
};

class HashTable {
    vector<HashNode> table;
    int M;
    
    int hash1(int key) { return key % M; }
    int hash2(int key) { return 5 - (key % 5); }
public:
    HashTable(int size) : M(size) {
        table.resize(M);
    }
    void insert(int key) {
        for (int i = 0; i < M; ++i) {
            int idx = (hash1(key) + i * hash2(key)) % M;
            if (table[idx].status == EntryStatus::EMPTY) {
                table[idx].key = key;
                table[idx].status = EntryStatus::OCCUPIED;
                return;
            }
        }
        cout << "Ошибка: Таблица заполнена \n";
    }
    void print() {
        cout << "\n---Хеш-таблица---\n";
        cout << "Индекс | Значение\n";
        cout << "-------+---------\n";
        for (int i = 0; i < M; ++i) {
            cout << setw(6) << i << " | ";
            if (table[i].status == EntryStatus::OCCUPIED) {
                cout << table[i].key;
            }
            else {
                cout << "[пусто]";
            }
            cout << endl;
        }
        cout << "---------------------------------\n";
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    HashTable ht(7);
    vector<int> keys = { 3,10,17,24,31,38,45 };
    for (int key : keys) {
        ht.insert(key);
    }
    ht.print();
}

// Задача 5.
// Вставить в таблицу(размер 13) ключи: 26, 39, 15, 2, 41, 17, 30, 8, 53.
// Хеш - функция : h(k) = k mod 13, метод пробирования — псевдослучайное.Вывести таблицу.
#include <random>

enum class EntryStatus {EMPTY, OCCUPIED};

struct HashNode {
    int key;
    EntryStatus status;
    HashNode() : key(-1), status(EntryStatus::EMPTY) {}
};

class HashTable {
    vector<HashNode> table;
    int M;

    int hash(int key) { return key % M; }
public:
    HashTable(int size) : M(size) {
        table.resize(M);
    }
    void insert(int key) {
        int index = hash(key);
        if (table[index].status == EntryStatus::OCCUPIED) {
            // Инициализируем генератор псевдослучайных чисел ключом
           // Это гарантирует, что для одного и того же ключа
           // последовательность проб будет одинаковой.
            srand(key);
            for (int i = 0; i < M; ++i) {
                // Генерируем "случайный" сдвиг и новый индекс
                int step = rand();
                int new_index = (hash(key) + step) % M;
                // Проверяем, свободна ли новая ячейка
                if (table[new_index].status == EntryStatus::EMPTY) {
                    index = new_index; // Нашли свободную ячейку
                    break;
                }
                // Если после всех попыток не нашли, сообщаем об ошибке
                if (i == M - 1) {
                    cout << "Не удалось найти ячейку " << endl;
                    return;
                }
            }
        }
        // Вставляем ключ в найденную (или начальную) ячейку
        table[index].key = key;
        table[index].status = EntryStatus::OCCUPIED;
    }
    void print() {
        cout << "\n --- Хеш-таблица ---\n";
        cout << "Индекс | Ключ\n";
        cout << "----------------\n";
        for (int i = 0; i < M; ++i) {
            cout << setw(6) << i << " | ";
            if (table[i].status == EntryStatus::OCCUPIED) {
                cout << table[i].key;
            }
            else {
                cout << "[пусто]";
            }
            cout << endl;
        }
        cout << "-----------------------\n";
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    HashTable ht(13);
    vector<int> keys = { 26, 39, 15, 2, 41, 17, 30, 8, 53 };
    for (int key : keys) {
        ht.insert(key);
    }
    ht.print();
} 

// Задача 10.
// Построить хеш - таблицу(размер 10) для чисел : 5, 15, 25, 5, 35, 15, 45, 5, 55.
// Хеш - функция : h(k) = k mod 10, метод цепочек.Вывести таблицу и найти, сколько раз встречается
// число 5.

struct HashNode {
    int key;
    int count;
};

class Hashtable {
    vector<vector<HashNode>> table;
    int M;

    int hash(int key) { return key % M; }
public:
    Hashtable(int size) : M(size) {
        table.resize(M);
    }
    void insert(int key) {
        int index = hash(key);
        // Сначала ищем ключ в цепочке
        for (auto& node : table[index]) {
            if (node.key == key) {
                // Если нашли, увеличиваем счетчик и выходим
                node.count++;
                return;
            }
        }
        // Если не нашли, добавляем новый узел
        table[index].push_back({key, 1});
    }

    int getFrequency(int key) {
        int index = hash(key);
        for (const auto& node : table[index]) {
            if (node.key == key) {
                return node.count;
            }
        }
        return 0;
    }

    void print() {
        cout << "\nМетод цепочек\n";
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
        cout << "---------------------------------\n";
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    Hashtable ht(10);
    vector<int> keys = { 5, 15, 25, 5, 35, 15, 45, 5, 55 };
    for (int key : keys) {
        ht.insert(key);
    }
    ht.print();
    int keyFind = 5;
    int fr = ht.getFrequency(keyFind);
    cout << "Число " << keyFind << " встречается " << fr << " раз\n";
} 

// Задача 11.
// Дана строка : "абракадабра".
// Построить хеш - таблицу(размер 5), где ключи — символы, а значения — количество их вхождений.
// Хеш - функция : h(c) = (код буквы) mod 5.
// Вывести таблицу и найти, сколько раз встречается буква 'а'.

struct HashNode {
    char key;
    int count;
};

class HashTable {
    vector<vector<HashNode>> table;
    int M;

    int hash(char c) { return (unsigned)c % M; }
public:
    HashTable(int size) : M(size) {
        table.resize(M);
    }
    void insert(char key) {
        int index = hash(key);
        for (auto& node : table[index]) {
            if (node.key == key) {
                node.count++;
                return;
            }
        }
        table[index].push_back({ key,1 });
    }
    int getFreq(char key) {
        int index = hash(key);
        for (const auto& node : table[index]) {
            if (node.key == key) {
                return node.count;
            }
        }
        return 0;
    }
    void print() {
        cout << "\nТаблица\n";
        for (int i = 0; i < M; ++i) {
            cout << i <<": ";
            if (table[i].empty()) {
                cout << "[пусто]";
            }
            else {
                for (auto& node : table[i]) {
                    cout << "-> (" << node.key << ", " << node.count << ") ";
                }
            }
            cout << endl;
        }
        cout << "----------------------------------------------\n";
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    string text = "абракадабра";
    HashTable ht(5);
    for (char c : text) {
        ht.insert(c);
    }
    ht.print();
    char find = 'а';
    cout << "Буква " << find << " встретилась " << ht.getFreq(find) << " раз";
} 

// Задача 12.
// Дан список слов : ["кот", "собака", "кот", "мышь", "собака", "кот"] .
// Построить хеш - таблицу(размер 4), где ключи — слова, а значения — их частоты.
// Хеш - функция : h(s) = (длина слова) mod 4.
// Вывести таблицу и определить, сколько раз встречается слово "кот".

struct HashNode {
    string key;
    int count;
};

class HashTable {
private:
    vector<vector<HashNode>> table;
    int M; 

    int hash(const string& key) const {
        return key.length() % M;
    }

public:
    HashTable(int size) : M(size) {
        table.resize(M);
    }

    void insert(const string& key) {
        int index = hash(key);
        // Ищем слово в цепочке
        for (auto& node : table[index]) {
            if (node.key == key) {
                // Если нашли, увеличиваем счетчик и выходим
                node.count++;
                return;
            }
        }
        // Если не нашли, добавляем новый узел
        table[index].push_back({ key, 1 });
    }

    int getFrequency(const string& key) const {
        int index = hash(key);
        for (const auto& node : table[index]) {
            if (node.key == key) {
                return node.count;
            }
        }
        return 0; // Если слово не найдено
    }

    void print() const {
        cout << "--- Хеш-таблица (Метод цепочек, M=4) ---\n";
        for (int i = 0; i < M; ++i) {
            cout << "Ячейка " << i << ": ";
            if (table[i].empty()) {
                cout << "[пусто]\n";
            }
            else {
                for (const auto& node : table[i]) {
                    cout << "-> (\"" << node.key << "\", " << node.count << ") ";
                }
                cout << endl;
            }
        }
        cout << "-------------------------------------------\n";
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    vector<string> words = { "кот", "собака", "кот", "мышь", "собака", "кот" };
    const int TABLE_SIZE = 4;
    HashTable ht(TABLE_SIZE);
    for (const string& word : words) {
        ht.insert(word);
    }
    ht.print();
    string wordToFind = "кот";
    int frequency = ht.getFrequency(wordToFind);
    cout << "Слово \"" << wordToFind << "\" встречается " << frequency << " раз(а).\n";
} 

// Задача 13.
// Даны пары : (1, "apple"), (2, "banana"), (3, "cherry"), (1, "apricot"), (4, "date").
// Построить хеш - таблицу(размер 3) методом цепочек.
// Хеш - функция : h(k) = k mod 3.
// Вывести таблицу и найти все значения для ключа 1.

struct HashNode {
    int key;
    vector<string> values;
};

class HashTable {
    vector<vector<HashNode>> table;
    int M;

    int hash(int key) const { return key % M; }
public:
    HashTable(int size) : M(size) {
        table.resize(M);
    }
    void insert(int key, const string& value) {
        int index = hash(key);
        for (auto& node : table[index]) {
            if (node.key == key) {
                node.values.push_back(value);
                return;
            }
        }
        table[index].push_back({ key, {value} });
    }
    vector<string> getValues(int key) const {
        int index = hash(key);
        for (const auto& node : table[index]) {
            if (node.key == key) {
                return node.values;
            }
        }
        return {};
    }
    void print() {
        cout << "--- Таблица ---\n";
        for (int i = 0; i < M; ++i) {
            cout << i << ": ";
            if (table[i].empty()) {
                cout << "[пусто]";
            }
            else {
                for (const auto& node : table[i]) {
                    cout << "-> (" << node.key << ", {";
                    for (int j = 0; j < node.values.size(); ++j) {
                        cout << node.values[j];
                        if (j < node.values.size() - 1) {
                            cout << ", ";
                        }
                    }
                    cout << "}) ";
                }
            }
            cout << endl;
        }
        cout << "-----------------------------------\n";
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    vector<pair<int, string>> data = {
        {1, "apple"}, {2, "banana"}, {3, "cherry"},
        {1, "apricot"}, {4, "date"}
    };
    HashTable ht(3);
    for (const auto& pair : data) {
        ht.insert(pair.first, pair.second);
    }
    ht.print();
    int keyToFind = 1;
    vector<string> values = ht.getValues(keyToFind);
    if (!values.empty()) {
        cout << "Найденные значения: ";
        for (size_t i = 0; i < values.size(); ++i) {
            cout << "\"" << values[i] << "\"" << (i == values.size() - 1 ? "" : ", ");
        }
        cout << ".\n";
    }
    else {
        cout << "Для ключа " << keyToFind << " значений не найдено.\n";
    }
} 

// Дан массив чисел : [10, 20, 30, 20, 40, 10, 50] .
// Построить хеш - таблицу(размер 7), где ключи — числа, а значения — количество их вхождений.
// Хеш - функция : h(k) = k mod 7.
// Вывести таблицу и найти все дубликаты(числа, встречающиеся более 1 раза).

struct HashNode {
    int key;
    int count;
};

class HashTable {
private:
    vector<vector<HashNode>> table;
    int M; 

    int hash(int key) const { return key % M; }

public:
    HashTable(int size) : M(size) {
        table.resize(M);
    }

    void insert(int key) {
        int index = hash(key);
        for (auto& node : table[index]) {
            if (node.key == key) {
                node.count++;
                return;
            }
        }
        table[index].push_back({ key, 1 });
    }

    vector<int> findDuplicates() const {
        vector<int> duplicates;
        // Проходим по всей таблице
        for (int i = 0; i < M; ++i) {
            // Проходим по каждой цепочке
            for (const auto& node : table[i]) {
                if (node.count > 1) {
                    duplicates.push_back(node.key);
                }
            }
        }
        return duplicates;
    }

    void print() const {
        cout << "--- Хеш-таблица (Метод цепочек, M=7) ---\n";
        for (int i = 0; i < M; ++i) {
            cout << "Ячейка " << i << ": ";
            if (table[i].empty()) {
                cout << "[пусто]\n";
            }
            else {
                for (const auto& node : table[i]) {
                    cout << "-> (" << node.key << ", " << node.count << ") ";
                }
                cout << endl;
            }
        }
        cout << "------------------------------------------\n";
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    vector<int> numbers = { 10, 20, 30, 20, 40, 10, 50 };
    HashTable ht(7);
    for (int num : numbers) {
        ht.insert(num);
    }
    ht.print();
    vector<int> duplicates = ht.findDuplicates();
    if (!duplicates.empty()) {
        cout << "Найденные дубликаты: ";
        for (size_t i = 0; i < duplicates.size(); ++i) {
            cout << duplicates[i] << (i == duplicates.size() - 1 ? "" : ", ");
        }
        cout << ".\n";
    }
    else {
        cout << "Дубликаты не найдены.\n";
    }
} 

// Задача 15.
// Дан список : [5, 10, 5, 15, 10, 20] .
// Построить хеш - таблицу(размер 5), где ключи — элементы списка, а значения — списки их
// индексов.
// Хеш - функция : h(k) = k mod 5.
// Вывести таблицу и найти все позиции, где встречается число 10.

struct HashNode {
    int key;
    vector<int> indices;
};

class HashTable {
private:
    vector<vector<HashNode>> table;
    int M;

    int hash(int key) const { return key % M; }

public:
    HashTable(int size) : M(size) {
        table.resize(M);
    }

    void insert(int key, int index) {
        int h = hash(key);
        // Ищем ключ в цепочке
        for (auto& node : table[h]) {
            if (node.key == key) {
                // Если нашли, добавляем новый индекс в его вектор
                node.indices.push_back(index);
                return;
            }
        }
        // Если не нашли, создаем новый узел с вектором, содержащим один индекс
        table[h].push_back({ key, {index} });
    }

    vector<int> getIndices(int key) const {
        int h = hash(key);
        for (const auto& node : table[h]) {
            if (node.key == key) {
                return node.indices; // Возвращаем найденный вектор
            }
        }
        return {}; // Возвращаем пустой вектор, если ключ не найден
    }

    void print() const {
        cout << "--- Хеш-таблица (Метод цепочек, M=5) ---\n";
        for (int i = 0; i < M; ++i) {
            cout << "Ячейка " << i << ": ";
            if (table[i].empty()) {
                cout << "[пусто]\n";
            }
            else {
                for (const auto& node : table[i]) {
                    cout << "-> (" << node.key << ", {";
                    // Аккуратно выводим список индексов
                    for (size_t j = 0; j < node.indices.size(); ++j) {
                        cout << node.indices[j] << (j == node.indices.size() - 1 ? "" : ", ");
                    }
                    cout << "}) ";
                }
                cout << endl;
            }
        }
        cout << "-------------------------------------------\n";
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    vector<int> numbers = { 5, 10, 5, 15, 10, 20 };
    HashTable ht(5);
    for (int i = 0; i < numbers.size(); ++i) {
        ht.insert(numbers[i], i); // Передаем и число, и его индекс
    }
    ht.print();
    int keyToFind = 10;
    vector<int> indices = ht.getIndices(keyToFind);
    if (!indices.empty()) {
        cout << "Число " << keyToFind << " найдено на позициях (индексах): ";
        for (size_t i = 0; i < indices.size(); ++i) {
            cout << indices[i] << (i == indices.size() - 1 ? "" : ", ");
        }
        cout << ".\n";
    }
    else {
        cout << "Число " << keyToFind << " в списке не найдено.\n";
    }
} 

// 9. Проверка на наличие чередующихся символов
// В заданном trie - дереве(8 слов) найти все слова, в которых символы чередуются
// (например, "abab" или "1212").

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
        if (node->isEnd) words.push_back(current);
        for (int i = 0; i < 26; ++i) {
            if (node->children[i]) {
                collectWords(node->children[i], current + char('a' + i), words);
            }
        }
    }

    bool isAlternating(const string& word) const {
        if (word.length() < 2) return false;
        for (int i = 2; i < word.length(); ++i) {
            if (word[i] != word[i - 2]) return false;
        }
        return word[0] != word[1];
    }
public:
    Trie() {
        root = new TrieNode();
    }
    ~Trie() { delete root; }
    void insert(const string& word) {
        TrieNode* node = root;
        for (char ch : word) {
            int index = ch - 'a';
            if (index < 0 || index >= 26) continue;
            if (!node->children[index]) {
                node->children[index] = new TrieNode();
            }
            node = node->children[index];
        }
        node->isEnd = true;
    }
    vector<string> getWords() {
        vector<string> all, result;
        collectWords(root, "", all);
        for (const string& word : all) {
            if (isAlternating(word)) {
                result.push_back(word);
            }
        }
        return result;
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    Trie trie;
    vector<string> words = { "abab", "cdcd", "apple", "banana", "1212", "aaaa", "ababab", "xyxy" };
    for (const string& word : words) {
        trie.insert(word);
    }
    vector<string> alternating = trie.getWords();
    cout << "Слова с чередованием символов: \n";
    for (const string& word : alternating) {
        cout << word << "\n";
    }
} 

// 10. Построение trie - дерева из обратных слов
// Дано trie - дерево(5 слов).Построить новое trie - дерево, в котором каждое слово
// записано задом наперѐд(аналогично примеру 2, но с дополнительными
// условиями, например, исключая слова - палиндромы).

struct TrieNode {
    TrieNode* children[26];
    bool isEnd;
    TrieNode() {
        isEnd = false;
        for (int i = 0; i < 26; ++i)
            children[i] = nullptr;
    }
    ~TrieNode() {
        for (int i = 0; i < 26; ++i)
            delete children[i];
    }
};

class Trie {
    TrieNode* root;

    void collectWords(TrieNode* node, string current, vector<string>& words) const {
        if (!node) return;
        if (node->isEnd) words.push_back(current);
        for (int i = 0; i < 26; ++i) {
            if (node->children[i])
                collectWords(node->children[i], current + char('a' + i), words);
        }
    }

    bool isPalindrome(const string& word) const {
        int n = word.length();
        for (int i = 0; i < n / 2; ++i) {
            if (word[i] != word[n - 1 - i]) return false;
        }
        return true;
    }
public:
    Trie() { root = new TrieNode(); }
    ~Trie() { delete root; }

    void insert(const string& word) {
        TrieNode* node = root;
        for (char ch : word) {
            int index = ch - 'a';
            if (index < 0 || index >= 26) continue;
            if (!node->children[index])
                node->children[index] = new TrieNode();
            node = node->children[index];
        }
        node->isEnd = true;
    }

    vector<string> getAllWords() const {
        vector<string> words;
        collectWords(root, "", words);
        return words;
    }

    void printWords() const {
        vector<string> words = getAllWords();
        for (const string& word : words)
            cout << word << "\n";
    }

    Trie buildReversedNonPalindromicTrie() const {
        Trie newTrie;
        vector<string> words = getAllWords();
        for (string word : words) {
            if (!isPalindrome(word)) {
                reverse(word.begin(), word.end());
                newTrie.insert(word);
            }
        }
        return newTrie;
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    Trie original;
    vector<string> words = { "hello", "level", "world", "radar", "code" };
    for (const string& word : words)
        original.insert(word);
    cout << "--- Исходные слова ---\n";
    original.printWords();
    Trie reversed = original.buildReversedNonPalindromicTrie();
    cout << "\n--- Обратные слова (без палиндромов) ---\n";
    reversed.printWords();
} */




// Приведите содержимое хеш - таблицы, образованной вставками элементов с ключами E A S Y Q U T I O N 
// в указанном порядке в первоначально пустую таблицу размером M = 16, использующую линейное исследование(опробование).
// Для преобразования k - ой буквы алфавита в индекс таблицы используйте хеш - функцию 11k mod M.
/*
enum class EntryStatus {EMPTY, OCCUPIED};

struct HashNode {
    char key;
    EntryStatus status;
    HashNode () : key(' '), status(EntryStatus::EMPTY) {}
};

class HashTable {
    vector<HashNode> table;
    int M;

    int hash(char key) { return (11 * (key - 'A' + 1)) % M; } // порядковый номер группы
public:
    HashTable(int size) : M(size) {
        table.resize(M);
    }
    void insert(char key) {
        int h = hash(key);
        for (int i = 0; i < M; ++i) {
            int idx = (h + i) % M;
            if (table[idx].status == EntryStatus::EMPTY) {
                table[idx].key = key;
                table[idx].status = EntryStatus::OCCUPIED;
                return;
            }
        }
    }
    void print() {
        cout << "\nТаблица\n";
        for (int i = 0; i < M; ++i) {
            cout << i << ": ";
            if (table[i].status == EntryStatus::EMPTY) {
                cout << "[пусто]\n";
            }
            else {
                cout << table[i].key << endl;
            }
        }
        cout << "---------------------------\n";
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    HashTable ht(16);
    string text = "EASYQUTION";
    for (char ch : text) {
        ht.insert(ch);
    }
    ht.print();
}

// Из заданного trie - дерева(10 слов) удалить все слова, которые содержат указанную подстроку.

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

    bool isLeaf(TrieNode* node) {
        for (int i = 0; i < 26; ++i) {
            if (node->children[i]) return false;
        }
        return true;
    }

    void collectWord(TrieNode* node, string current, vector<string>& words) {
        if (!node) return;
        if (node->isEnd) {
            words.push_back(current);
        }
        for (int i = 0; i < 26; ++i) {
            if (node->children[i]) {
                collectWord(node->children[i], current + char('a' + i), words);
            }
        }
    }

    bool removeHelper(TrieNode* node, const string& word, int depth) {
        if (!node) return false;
        if (word.length() == depth) {
            if (!node->isEnd) return false; // Такого слова и так нет
            node->isEnd = false; // Логически удаляем
            return isLeaf(node); // Сообщаем, можно ли удалить физически
        }
        int index = word[depth] - 'a';
        if (!node->children[index]) return false;

        if (removeHelper(node->children[index], word, depth + 1)) {
            delete node->children[index];
            node->children[index] = nullptr;
            // можно ли удалить текущий удакатель после удаления дочернего
            return !node->isEnd && isLeaf(node);
        }
        return false;
    }
public:
    Trie() {
        root = new TrieNode();
    }
    ~Trie() { delete root; }
    void insert(const string& word) {
        TrieNode* node = root;
        for (char ch : word) {
            int index = ch - 'a';
            if (!node->children[index]) {
                node->children[index] = new TrieNode();
            }
            node = node->children[index];
        }
        node->isEnd = true;
    }
    void remove(const string& word) {
        if (!word.empty()) {
            removeHelper(root, word, 0);
        }
    }
    void removeSubstr(const string& substr) {
        vector<string> all;  collectWord(root, "", all);
        for (const string& word : all) {
            if (word.find(substr) != string::npos) {
                remove(word);
            }
        }
    }
    void print() {
        vector<string> result;
        collectWord(root, "", result);
        for (const string& word : result) {
            cout << word << "\n";
        }
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    Trie trie;
    vector<string> words = { "apple", "application", "happy", "garage", "maple", "sample", "snap", "clap", "apply", "pineapple" };
    for (const string& word : words) {
        trie.insert(word);
    }
    trie.print();
    string substr;
    cout << "Введите подстроку для удаления: ";
    cin >> substr;
    trie.removeSubstr(substr);
    trie.print();
} */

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

    void collectWord(TrieNode* node, string current, vector<string>& words) const {
        if (!node) return;
        if (node->isEnd) {
            words.push_back(current);
        }
        for (int i = 0; i < 26; ++i) {
            if (node->children[i]) {
                collectWord(node->children[i], current + char('a' + i), words);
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
            if (!node->children[index]) {
                node->children[index] = new TrieNode();
            }
            node = node->children[index];
        }
        node->isEnd = true;
    }
    void print() {
        vector<string> words;
        collectWord(root, "", words);
        cout << "Дерево: \n";
        for (const string& word : words) {
            cout << word << "\n";
        }
        cout << "-----------------------------\n";
    }
    Trie reverseTrie() {
        vector<string> words;
        Trie trie2;
        collectWord(root, "", words);
        for (const string& word : words) {
            string reversed_word = word;
            reverse(reversed_word.begin(), reversed_word.end());
            trie2.insert(reversed_word);

        }
        return trie2;
    }
};



int main() {
    setlocale(LC_ALL, "rus");
    Trie trie;
    vector<string> words= { "apple", "banana", "level", "potato", "string" };
    for (const string& word : words) {
        trie.insert(word);
    }
    trie.print();
    Trie trie2 = trie.reverseTrie();
    trie2.print();
}

