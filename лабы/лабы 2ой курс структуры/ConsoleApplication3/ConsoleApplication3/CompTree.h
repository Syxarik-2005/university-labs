#pragma once

#include "Trie.h"
#include <algorithm>

template <typename T>
struct CompNode {
    string value;                // сжатая строка
    vector<CompNode<T>*> children;
    bool isEndOfWord = false;
    int count = 0;               // количество слов с этим префиксом

    CompNode(const string& val) : value(val), count(0) {}
};

template <typename T>
class CompTree : public Trie<T> {
private:
    CompNode<T>* root;

    void deleteNode(CompNode<T>* node) {
        for (auto child : node->children) {
            deleteNode(child);
        }
        delete node;
    }

    // Вспомогательная функция для поиска общего префикса двух строк
    int commonPrefixLength(const string& a, const string& b) const {
        int len = min(a.length(), b.length());
        for (int i = 0; i < len; i++) {
            if (a[i] != b[i]) return i;
        }
        return len;
    }

    // Вставка в сжатое дерево
    bool insertHelper(CompNode<T>* node, const string& word) {
        node->count++;
        for (auto child : node->children) {
            int commonLen = commonPrefixLength(child->value, word);
            if (commonLen > 0) {
                if (commonLen == (int)child->value.length() && commonLen == (int)word.length()) {
                    // Полное совпадение
                    if (!child->isEndOfWord) {
                        child->isEndOfWord = true;
                    }
                    return false; // слово уже есть
                }
                else if (commonLen == (int)child->value.length()) {
                    // Префикс совпадает, слово длиннее
                    return insertHelper(child, word.substr(commonLen));
                }
                else {
                    // Разделяем узел
                    string commonPrefix = word.substr(0, commonLen);
                    string childSuffix = child->value.substr(commonLen);
                    string wordSuffix = word.substr(commonLen);

                    // Новый узел с общим префиксом
                    CompNode<T>* newNode = new CompNode<T>(commonPrefix);
                    newNode->count = child->count + 1;

                    // Обновляем старый узел - теперь суффикс его значения
                    child->value = childSuffix;

                    // Перемещаем child в новый узел
                    newNode->children.push_back(child);

                    // Если слово заканчивается здесь
                    if (wordSuffix.empty()) {
                        newNode->isEndOfWord = true;
                    }
                    else {
                        // Добавляем новый узел для суффикса слова
                        CompNode<T>* newChild = new CompNode<T>(wordSuffix);
                        newChild->isEndOfWord = true;
                        newChild->count = 1;
                        newNode->children.push_back(newChild);
                    }

                    // Заменяем child в node->children на newNode
                    auto it = find(node->children.begin(), node->children.end(), child);
                    if (it != node->children.end()) {
                        *it = newNode;
                    }
                    return true;
                }
            }
        }

        // Нет совпадений - просто добавляем новый узел
        CompNode<T>* newNode = new CompNode<T>(word);
        newNode->isEndOfWord = true;
        newNode->count = 1;
        node->children.push_back(newNode);
        return true;
    }

    // Поиск слова
    bool searchHelper(CompNode<T>* node, const string& word) const {
        for (auto child : node->children) {
            int commonLen = commonPrefixLength(child->value, word);
            if (commonLen == (int)child->value.length()) {
                if (commonLen == (int)word.length()) {
                    return child->isEndOfWord;
                }
                else {
                    return searchHelper(child, word.substr(commonLen));
                }
            }
        }
        return false;
    }

    // Вспомогательная функция для вывода
    void printHelper(CompNode<T>* node, string word) const {
        word += node->value;
        if (node->isEndOfWord) {
            cout << word << "\n";
        }
        for (auto child : node->children) {
            printHelper(child, word);
        }
    }

    void printToFileHelper(CompNode<T>* node, string word, ofstream& fout) const {
        word += node->value;
        if (node->isEndOfWord) {
            fout << word << "\n";
        }
        for (auto child : node->children) {
            printToFileHelper(child, word, fout);
        }
    }

    void task2Helper(CompNode<T>* node, string word, ofstream& fout, int K, string cmp) const {
        word += node->value;
        if (node->isEndOfWord) {
            bool condition = (cmp == "<" && (int)word.length() < K) ||
                (cmp == ">" && (int)word.length() > K) ||
                (cmp == "=" && (int)word.length() == K);
            if (condition) {
                fout << word << "\n";
            }
        }
        for (auto child : node->children) {
            task2Helper(child, word, fout, K, cmp);
        }
    }

    bool removeHelper(CompNode<T>* node, const string& word) {
        for (auto it = node->children.begin(); it != node->children.end(); ++it) {
            CompNode<T>* child = *it;
            int commonLen = commonPrefixLength(child->value, word);
            if (commonLen == (int)child->value.length() && commonLen <= (int)word.length()) {
                if (commonLen == (int)word.length()) {
                    if (!child->isEndOfWord) return false;
                    child->isEndOfWord = false;
                    child->count--;
                    if (child->count == 0) {
                        delete child;
                        node->children.erase(it);
                    }
                    else {
                        

                    }
                    node->count--;
                    return true;
                }
                else {
                    bool res = removeHelper(child, word.substr(commonLen));
                    if (res) {
                        node->count--;
                        if (child->count == 0) {
                            auto it2 = find(node->children.begin(), node->children.end(), child);
                            if (it2 != node->children.end()) {
                                delete child;
                                node->children.erase(it2);
                            }
                        }
                        return true;
                    }
                    return false;
                }
            }
        }
        return false;
    }

public:
    CompTree() {
        root = new CompNode<T>("");
        root->count = 0;
    }

    ~CompTree() {
        deleteNode(root);
    }

    void insert(const string& word) override {
        insertHelper(root, word);
    }

    bool search(const string& word) const override {
        return searchHelper(root, word);
    }

    void remove(const string& word) override {
        removeHelper(root, word);
    }

    void print() const {
        for (auto child : root->children) {
            printHelper(child, "");
        }
    }

    void printFile(ofstream& fout) const {
        for (auto child : root->children) {
            printToFileHelper(child, "", fout);
        }
    }

    void task2(ofstream& fout, int K, string cmp) const {
        for (auto child : root->children) {
            task2Helper(child, "", fout, K, cmp);
        }
    }
};
