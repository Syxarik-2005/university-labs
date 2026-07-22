#include <iostream>
#include <fstream>
#include <string>
#include <vector>
#include <algorithm> // Нужен для remove_if

using namespace std;

// --- Структуры узла и ребра ---
// (Архитектура с вектором сохранена, чтобы не использовать <map>)
template <typename CharT>
class TrieNode;

template <typename CharT>
struct Edge {
    using StringType = basic_string<CharT>;
    StringType label;
    TrieNode<CharT>* child;
};

template <typename CharT>
class TrieNode {
public:
    vector<Edge<CharT>> children;
    int wordCount;

    TrieNode() : wordCount(0) {}

    ~TrieNode() {
        for (auto& edge : children) {
            delete edge.child;
        }
    }
};

// --- Основной класс Trie с поддержкой двух состояний ---
template <typename CharT>
class Trie {
private:
    using StringType = basic_string<CharT>;
    using Node = TrieNode<CharT>;

    Node* root;
    bool isCompressed;

    // --- 1. ЛОГИКА ДЛЯ СТАНДАРТНОГО (НЕСЖАТОГО) ДЕРЕВА ---

    void insertStandard(const StringType& word) {
        Node* current = root;
        for (const auto& ch : word) {
            Edge<CharT>* foundEdge = nullptr;
            for (auto& edge : current->children) {
                if (edge.label[0] == ch) {
                    foundEdge = &edge;
                    break;
                }
            }
            if (foundEdge) {
                current = foundEdge->child;
            }
            else {
                Node* newNode = new Node();
                current->children.push_back({ StringType(1, ch), newNode });
                current = newNode;
            }
        }
        current->wordCount++;
    }

    Node* removeStandardRecursive(Node* current, const StringType& word, int depth) {
        if (!current) return nullptr;

        if (depth == word.length()) {
            if (current->wordCount > 0) current->wordCount--;
            // Если у узла нет потомков и он больше не конец слова, его можно удалить
            if (current->wordCount == 0 && current->children.empty()) {
                delete current;
                return nullptr;
            }
            return current;
        }

        char ch = word[depth];
        auto it = find_if(current->children.begin(), current->children.end(),
            [ch](const Edge<CharT>& e) { return e.label[0] == ch; });

        if (it != current->children.end()) {
            it->child = removeStandardRecursive(it->child, word, depth + 1);
            // Если дочерний узел был удален, удаляем и ребро
            if (it->child == nullptr) {
                current->children.erase(it);
            }
        }

        // Если текущий узел можно удалить после удаления потомка
        if (current != root && current->wordCount == 0 && current->children.empty()) {
            delete current;
            return nullptr;
        }
        return current;
    }

    // --- 2. ЛОГИКА ДЛЯ СЖАТОГО (RADIX) ДЕРЕВА ---

    void insertCompressed(const StringType& word) {
        // Эта логика уже была реализована в предыдущем ответе
        Node* currentNode = root;
        StringType remainingWord = word;

        while (true) {
            Edge<CharT>* nextEdge = nullptr;
            if (!remainingWord.empty()) {
                for (auto& edge : currentNode->children) {
                    if (!edge.label.empty() && edge.label[0] == remainingWord[0]) {
                        nextEdge = &edge;
                        break;
                    }
                }
            }

            if (nextEdge == nullptr) {
                if (!remainingWord.empty()) {
                    currentNode->children.push_back({ remainingWord, new Node() });
                    currentNode->children.back().child->wordCount = 1;
                }
                return;
            }

            size_t commonPrefixLen = 0;
            while (commonPrefixLen < remainingWord.length() && commonPrefixLen < nextEdge->label.length() &&
                remainingWord[commonPrefixLen] == nextEdge->label[commonPrefixLen]) {
                commonPrefixLen++;
            }

            if (commonPrefixLen < nextEdge->label.length()) {
                StringType oldLabelSuffix = nextEdge->label.substr(commonPrefixLen);
                StringType newWordSuffix = remainingWord.substr(commonPrefixLen);

                Node* originalChild = nextEdge->child;
                Node* splitNode = new Node();

                nextEdge->label = nextEdge->label.substr(0, commonPrefixLen);
                nextEdge->child = splitNode;

                splitNode->children.push_back({ oldLabelSuffix, originalChild });

                if (newWordSuffix.empty()) {
                    splitNode->wordCount++;
                }
                else {
                    splitNode->children.push_back({ newWordSuffix, new Node() });
                    splitNode->children.back().child->wordCount = 1;
                }
                return;
            }

            remainingWord = remainingWord.substr(commonPrefixLen);
            currentNode = nextEdge->child;

            if (remainingWord.empty()) {
                currentNode->wordCount++;
                return;
            }
        }
    }

    void removeCompressedRecursive(Node* current, const StringType& word) {
        if (word.empty()) { // Нашли узел
            if (current->wordCount > 0) current->wordCount--;
            return;
        }

        auto it = find_if(current->children.begin(), current->children.end(),
            [&word](const Edge<CharT>& e) { return word.rfind(e.label, 0) == 0; });

        if (it != current->children.end()) {
            removeCompressedRecursive(it->child, word.substr(it->label.length()));

            // После удаления пытаемся слить узлы
            if (it->child->wordCount == 0 && it->child->children.size() == 1) {
                // Узел-потомок больше не нужен, сливаем его с его единственным потомком
                Edge<CharT> grandchildEdge = it->child->children[0];
                Node* oldChild = it->child;

                it->label += grandchildEdge.label; // Склеиваем метки
                it->child = grandchildEdge.child; // Перенаправляем указатель

                // Освобождаем память от старого дочернего узла
                oldChild->children.clear(); // чтобы не удалить внука
                delete oldChild;
            }
            else if (it->child->wordCount == 0 && it->child->children.empty()) {
                // Если узел стал пустым листом, удаляем его
                delete it->child;
                current->children.erase(it);
            }
        }
    }

    // --- 3. ФУНКЦИИ СЖАТИЯ И РАСПАКОВКИ ---

    void compressRecursive(Node* node) {
        if (!node) return;
        for (auto& edge : node->children) {
            compressRecursive(edge.child);
        }

        // Пытаемся слить узлы, которые имеют только одного потомка и не являются концом слова
        if (node->wordCount == 0 && node->children.size() == 1) {
            Edge<CharT>& singleChildEdge = node->children[0];
            Node* childToMerge = singleChildEdge.child;

            // Склеиваем метку текущего ребра с меткой ребра потомка
            singleChildEdge.label += childToMerge->children[0].label;

            // Перенаправляем указатель на внука
            singleChildEdge.child = childToMerge->children[0].child;

            // Освобождаем память от сливаемого узла
            childToMerge->children.clear();
            delete childToMerge;
        }
    }

    void decompressRecursive(Node* node) {
        if (!node) return;

        vector<Edge<CharT>> newChildren;
        for (auto& edge : node->children) {
            if (edge.label.length() > 1) {
                // Разбиваем длинное ребро
                Node* currentParent = node;
                StringType label = edge.label;
                Node* finalChild = edge.child;

                for (size_t i = 0; i < label.length(); ++i) {
                    StringType charLabel(1, label[i]);
                    Node* nextNode = (i == label.length() - 1) ? finalChild : new Node();
                    if (i == 0) {
                        // Модифицируем первое ребро, чтобы не потерять его в векторе
                        edge.label = charLabel;
                        edge.child = nextNode;
                        currentParent = nextNode;
                    }
                    else {
                        currentParent->children.push_back({ charLabel, nextNode });
                        currentParent = nextNode;
                    }
                }
            }
            // Рекурсивно спускаемся дальше
            decompressRecursive(edge.child);
        }
    }

    // --- 4. ВСПОМОГАТЕЛЬНЫЕ ОБЩИЕ ФУНКЦИИ ---

    void collectWordsRecursive(Node* node, StringType currentPrefix, vector<StringType>& words) const {
        if (!node) return;
        if (node->wordCount > 0) {
            words.push_back(currentPrefix);
        }
        for (const auto& edge : node->children) {
            collectWordsRecursive(edge.child, currentPrefix + edge.label, words);
        }
    }

public:
    Trie() : isCompressed(false) { // По умолчанию создается обычное дерево
        root = new Node();
    }
    ~Trie() { delete root; }

    // --- ПУБЛИЧНЫЙ ИНТЕРФЕЙС ---

    void insert(const StringType& word) {
        if (isCompressed) {
            insertCompressed(word);
        }
        else {
            insertStandard(word);
        }
    }

    void remove(const StringType& word) {
        if (isCompressed) {
            removeCompressedRecursive(root, word);
        }
        else {
            root = removeStandardRecursive(root, word, 0);
        }
    }

    void compress() {
        if (isCompressed) return;
        // В стандартном дереве нужно сначала рекурсивно слить всех детей
        for (auto& edge : root->children) {
            compressRecursive(edge.child);
        }
        isCompressed = true;
        cout << "\nДерево сжато.\n";
    }

    void decompress() {
        if (!isCompressed) return;
        decompressRecursive(root);
        isCompressed = false;
        cout << "\nДерево распаковано.\n";
    }

    void printState() const {
        vector<StringType> allWords;
        collectWordsRecursive(root, "", allWords);
        cout << "--- Текущее состояние дерева (" << (isCompressed ? "Сжатое" : "Стандартное") << ") ---\n";
        for (const auto& w : allWords) {
            cout << "- " << w << endl;
        }
        cout << "-------------------------------------------\n";
    }

    void performTask(const string& filename, int K, char op) const {
        // Логика для индивидуального задания...
    }
};

int main() {
    setlocale(LC_ALL, "rus");

    cout << "--- Демонстрационный блок ---" << endl;
    Trie<char> tree;

    cout << "Вставляю слова в стандартное (несжатое) дерево...\n";
    tree.insert("applicate");
    tree.insert("apple");
    tree.insert("app");
    tree.insert("approx");
    tree.printState();

    cout << "Удаляю 'approx'...\n";
    tree.remove("approx");
    tree.printState();

    // Сжимаем дерево и смотрим на результат
    tree.compress();
    tree.printState();

    // Вставляем слово в уже сжатое дерево
    cout << "Вставляю 'application' в сжатое дерево...\n";
    tree.insert("application");
    tree.printState();

    // Распаковываем дерево обратно
    tree.decompress();
    tree.printState();

    return 0;
}