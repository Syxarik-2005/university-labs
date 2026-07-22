#include <iostream>
#include <fstream>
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
    TrieNode* children[26];  // 26 букв (англ. алфавит)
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
            if (node->children[i]) return false; // Если есть хотя бы один дочерний узел, это не лист
        }
        return true;
    }

    void collectWords(TrieNode* node, string current, vector<pair<string, int>>& result) {
        if (!node) return; // узел не существует

        if (node->IsEnd) {  // Если узел — конец слова
            result.push_back({ current, node->wordCount });
        }

        for (int i = 0; i < 26; ++i) {  // Обработка всех символов английского алфавита
            if (node->children[i]) {
                collectWords(node->children[i], current + char('a' + i), result);
            }
        }
    }

    void collectFilteredWords(TrieNode* node, string current, vector<string>& result, int K, char cmp) {
        if (!node) return;

        if (node->wordCount > 0 && !current.empty()) { // Если узел является концом слова (wordCount > 0) и само слово не пустое
            int len = current.length();
            if ((cmp == '<' && len < K) || (cmp == '>' && len > K) || (cmp == '=' && len == K)) {
                result.push_back(current);
            }
        }
        for (int i = 0; i < 26; ++i) {
            if (node->children[i])
                collectFilteredWords(node->children[i], current + char('a' + i), result, K, cmp);
        }
    }

    bool removeHelper(TrieNode* node, const string& word, int depth) {
        if (!node) return false; // Слово не найдено, если дошли до nullptr

        if (depth == word.size()) { // Дошли до конца слова, которое нужно удалить
            if (node->wordCount > 0) {
                node->wordCount--;
            }
            if (node->wordCount == 0) {
                node->IsEnd = false;  // Этот узел больше не является концом слова
            }
            return node->wordCount == 0 && isLeaf(node);
        }
        // Иначе, идем дальше по слову
        int index = word[depth] - 'a';  // Индекс для английского алфавита
        if (index < 0 || index >= 26 || !node->children[index]) return false;
        // Рекурсивно пытаемся удалить следующий символ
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
        if (word.empty() || !root) return;

        TrieNode* node = root;
        for (char ch : word) {
            ch = to_lower(ch);  // Преобразуем символ в нижний регистр
            int index = ch - 'a';  // Индекс для английского алфавита

            if (index < 0 || index >= 26) continue;  // Проверка, что символ в допустимом диапазоне

            if (!node->children[index]) {
                node->children[index] = new TrieNode();
            }
            node = node->children[index];
        }
        node->wordCount++;
        node->IsEnd = true;  // Устанавливаем, что это конец слова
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
        return node != nullptr && node->IsEnd;  // Проверяем, что узел — конец слова
    }

    void remove(const string& word) {
        if (word.empty() || !root) return;
        removeHelper(root, word, 0);
    }

    void printAllWords() {
        vector<pair<string, int>> words;
        if (root) {
            collectWords(root, "", words);
        }
        cout << "Слова в Trie: " << endl;
        if (words.empty()) {
            cout << "Trie пуст " << endl;
        }
        else {
            for (const auto& pair : words) {
                cout << pair.first;
                if (pair.second > 1) {
                    cout << " (" << pair.second << ")" << endl;
                }
                cout << endl;
            }
        }
        cout << "-----------------------------\n";
    }

    void printFilteredWordsToFile(const string& filename, int K, char cmp) {
        vector<string> result;
        collectFilteredWords(root, "", result, K, cmp);

        ofstream outFile(filename);
        if (!outFile) {
            cout << "Не удалось открыть файл '" << filename << "' для записи\n";
            return;
        }

        for (const std::string& word : result)
            outFile << word << '\n';
        outFile.close();
    }

    void loadTextToTrie(const string& filename, Trie& trie) {
        ifstream file(filename);
        if (!file) {
            cout << "Не удалось открыть файл " << filename << "\n";
            return;
        }

        cout << "Загрузка текста из '" << filename << "'...\n";
        string word;
        int count = 0;

        while (file >> word) {
            string clean;
            for (char ch : word) {
                if (is_alpha(ch))
                    clean += to_lower(ch);
            }
            if (!clean.empty()) {
                trie.insert(clean);
                count++;
            }
        }

        file.close();
        cout << "Завершена загрузка. Вставлено " << count << " обработанных слов.\n";
    }
};

int main()
{
    setlocale(LC_ALL, "rus");
    Trie trie;
    trie.loadTextToTrie("file.txt", trie);
    trie.printAllWords();
    int K;
    char cmp;
    cout << "\nВведите длину К и знак (<,>,=): ";
    cin >> K >> cmp;
    trie.printFilteredWordsToFile("final.txt", K, cmp);
}
