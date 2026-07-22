#pragma once

#include <iostream>
#include <vector>
#include <string>
#include <fstream>

using namespace std;

template <typename T>
struct Node {
    T value;
    vector<Node<T>*> children;
    bool isEndOfWord = false;
    int count = 0; 

    Node(T val) : value(val), count(0) {}
};

template <typename T>
class Trie {
protected:
    Node<T>* root;

    void deleteNode(Node<T>* node) {
        for (auto child : node->children) {
            deleteNode(child);
        }
        delete node;
    }

    void print(Node<T>* node, string word) const {
        if (node->isEndOfWord) {
            cout << word << "\n";
        }
        for (auto child : node->children) {
            print(child, word + child->value);
        }
    }

    void printToFile(Node<T>* node, string word, ofstream& fout) const {
        if (node->isEndOfWord) {
            fout << word << "\n";
        }
        for (auto child : node->children) {
            printToFile(child, word + child->value, fout);
        }
    }

    void task2(Node<T>* node, string word, ofstream& fout, int K, string cmp) const {
        if (node->isEndOfWord) {
            bool condition = (cmp == "<" && (int)word.length() < K) ||
                (cmp == ">" && (int)word.length() > K) ||
                (cmp == "=" && (int)word.length() == K);
            if (condition) {
                fout << word << "\n";
            }
        }
        for (auto child : node->children) {
            task2(child, word + child->value, fout, K, cmp);
        }
    }

    bool removeHelper(Node<T>* node, const string& word, int depth) {
        if (!node) return false;
        if (depth == (int)word.length()) {
            if (!node->isEndOfWord) return false;
            node->isEndOfWord = false;
            node->count--;
            return node->count == 0;
        }
        for (auto it = node->children.begin(); it != node->children.end(); ++it) {
            if ((*it)->value == word[depth]) {
                bool shouldDelete = removeHelper(*it, word, depth + 1);
                if (shouldDelete) {
                    delete* it;
                    node->children.erase(it);
                }
                else {
                    (*it)->count--;
                }
                return node->children.empty() && !node->isEndOfWord && node->count == 0;
            }
        }
        return false;
    }

public:
    Trie() {
        root = new Node<T>(' ');
        root->count = 0;
    }

    virtual ~Trie() {
        deleteNode(root);
    }

    virtual void insert(const string& word) {
        Node<T>* current = root;
        current->count++; 
        for (char c : word) {
            bool found = false;
            for (auto child : current->children) {
                if (child->value == c) {
                    current = child;
                    current->count++;
                    found = true;
                    break;
                }
            }
            if (!found) {
                Node<T>* newNode = new Node<T>(c);
                newNode->count = 1;
                current->children.push_back(newNode);
                current = newNode;
            }
        }
        current->isEndOfWord = true;
    }

    virtual bool search(const string& word) const {
        Node<T>* current = root;
        for (char c : word) {
            bool found = false;
            for (auto child : current->children) {
                if (child->value == c) {
                    current = child;
                    found = true;
                    break;
                }
            }
            if (!found) return false;
        }
        return current->isEndOfWord;
    }

    virtual void remove(const string& word) {
        removeHelper(root, word, 0);
    }

    void print() const {
        print(root, "");
    }

    void printFile(ofstream& fout) const {
        printToFile(root, "", fout);
    }

    void task2(ofstream& fout, int K, string cmp) const {
        task2(root, "", fout, K, cmp);
    }
};
