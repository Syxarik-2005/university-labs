#include "TrieNode.h"
#include <vector>
#include <iostream>

class CompressedTrie {
private:
    CompressedTrieNode* root;

    size_t commonPrefix(const string& a, const string& b) {
        size_t len = min(a.size(), b.size());
        size_t i = 0;
        while (i < len && a[i] == b[i]) ++i;
        return i;
    }

    void insert(CompressedTrieNode* node, const string& word) {
        for (int i = 0; i < 26; ++i) {
            if (!node->children[i] || node->edgeLabels[i].empty()) continue;
            size_t common = commonPrefix(node->edgeLabels[i], word);
            if (common == 0) continue;

            if (common < node->edgeLabels[i].size()) {
                string oldSuffix = node->edgeLabels[i].substr(common);
                string newSuffix = word.substr(common);

                CompressedTrieNode* split = new CompressedTrieNode();
                split->edgeLabels[oldSuffix[0] - 'a'] = oldSuffix;
                split->children[oldSuffix[0] - 'a'] = node->children[i];

                if (!newSuffix.empty()) {
                    CompressedTrieNode* newChild = new CompressedTrieNode();
                    newChild->wordCount++;
                    newChild->IsEnd = true;
                    split->edgeLabels[newSuffix[0] - 'a'] = newSuffix;
                    split->children[newSuffix[0] - 'a'] = newChild;
                }
                else {
                    split->wordCount++;
                    split->IsEnd = true;
                }

                node->edgeLabels[i] = node->edgeLabels[i].substr(0, common);
                node->children[i] = split;
                return;
            }
            else {
                insert(node->children[i], word.substr(common));
                return;
            }
        }
        if (!word.empty()) {
            int idx = word[0] - 'a';
            node->edgeLabels[idx] = word;
            node->children[idx] = new CompressedTrieNode();
            node->children[idx]->wordCount++;
            node->children[idx]->IsEnd = true;
        }
    }

    void collect(CompressedTrieNode* node, const string& current, vector<string>& result) {
        if (node->IsEnd) result.push_back(current);
        for (int i = 0; i < 26; ++i) {
            if (node->children[i]) {
                collect(node->children[i], current + node->edgeLabels[i], result);
            }
        }
    }

    void collectFilteredWords(CompressedTrieNode* node, const string& current, vector<string>& result, int K, char cmp) {
        if (!node) return;
        if (node->IsEnd) {
            int len = current.size();
            if ((cmp == '<' && len < K) || (cmp == '>' && len > K) || (cmp == '=' && len == K)) {
                result.push_back(current);
            }
        }
        for (int i = 0; i < 26; ++i) {
            if (node->children[i]) {
                collectFilteredWords(node->children[i], current + node->edgeLabels[i], result, K, cmp);
            }
        }
    }

public:
    CompressedTrie() { root = new CompressedTrieNode(); }
    ~CompressedTrie() { delete root; }

    void insert(const string& word) {
        insert(root, word);
    }

    void printAllWords() {
        vector<string> result;
        collect(root, "", result);
        cout << "—жатые слова:\n";
        for (const auto& w : result) cout << w << endl;
    }

    void printFilteredWordsToFile(const string& filename, int K, char cmp) {
        vector<string> result;
        collectFilteredWords(root, "", result, K, cmp);
        ofstream outFile(filename);
        for (const string& word : result)
            outFile << word << '\n';
        outFile.close();
    }
};