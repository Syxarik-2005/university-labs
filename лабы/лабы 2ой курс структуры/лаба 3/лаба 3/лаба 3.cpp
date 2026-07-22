#include <iostream>
#include <fstream>
#include <string>
#include <vector>

using namespace std;

bool is_alpha_char(char ch) {
    return (ch >= 'a' && ch <= 'z') || (ch >= 'A' && ch <= 'Z');
}

char to_lower_char(char ch) {
    if (ch >= 'A' && ch <= 'Z')
        return ch + ('a' - 'A');
    return ch;
}

class TrieNode {
public:
    string edgeLabels[26];
    TrieNode* children[26];
    int wordCount;

    TrieNode() : wordCount(0) {
        for (int i = 0; i < 26; ++i) {
            children[i] = nullptr;
            edgeLabels[i] = "";
        }
    }

    ~TrieNode() {
        for (int i = 0; i < 26; ++i) delete children[i];
    }

    bool isLeaf() const {
        for (int i = 0; i < 26; ++i) {
            if (children[i]) return false;
        }
        return true;
    }
};

class CompressedTrie {
private:
    TrieNode* root;

    size_t commonPrefixLength(const string& s1, const string& s2) {
        size_t len = min(s1.size(), s2.size());
        size_t i = 0;
        while (i < len && s1[i] == s2[i]) ++i;
        return i;
    }

    void insert(TrieNode* node, const string& word) {
        for (int i = 0; i < 26; ++i) {
            if (!node->children[i] || node->edgeLabels[i].empty()) continue;
            size_t common = commonPrefixLength(node->edgeLabels[i], word);
            if (common == 0) continue;

            if (common < node->edgeLabels[i].size()) {
                string oldSuffix = node->edgeLabels[i].substr(common);
                string newSuffix = word.substr(common);

                TrieNode* split = new TrieNode();
                split->edgeLabels[oldSuffix[0] - 'a'] = oldSuffix;
                split->children[oldSuffix[0] - 'a'] = node->children[i];

                if (!newSuffix.empty()) {
                    TrieNode* newChild = new TrieNode();
                    newChild->wordCount++;
                    split->edgeLabels[newSuffix[0] - 'a'] = newSuffix;
                    split->children[newSuffix[0] - 'a'] = newChild;
                }
                else {
                    split->wordCount++;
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
            node->children[idx] = new TrieNode();
            node->children[idx]->wordCount++;
        }
    }

    void collect(TrieNode* node, const string& current, vector<string>& result) {
        if (!node) return;
        if (node->wordCount > 0) result.push_back(current);
        for (int i = 0; i < 26; ++i) {
            if (node->children[i]) {
                collect(node->children[i], current + node->edgeLabels[i], result);
            }
        }
    }

    void collectFilteredWordsRecursive(TrieNode* node, const string& current, vector<string>& result, int K, char cmp) {
        if (!node) return;
        if (node->wordCount > 0) {
            int len = current.length();
            if ((cmp == '<' && len < K) || (cmp == '>' && len > K) || (cmp == '=' && len == K)) {
                result.push_back(current);
            }
        }

        for (int i = 0; i < 26; ++i) {
            if (node->children[i]) {
                collectFilteredWordsRecursive(node->children[i], current + node->edgeLabels[i], result, K, cmp);
            }
        }
    }

    void decompressRecursive(TrieNode* node) {
        for (int i = 0; i < 26; ++i) {
            if (!node->children[i] || node->edgeLabels[i].size() <= 1) continue;

            TrieNode* current = node;
            string label = node->edgeLabels[i];
            TrieNode* next = node->children[i];

            node->children[i] = nullptr;
            node->edgeLabels[i] = "";

            for (size_t j = 0; j < label.size(); ++j) {
                int idx = label[j] - 'a';
                TrieNode* newNode = (j == label.size() - 1) ? next : new TrieNode();
                current->children[idx] = newNode;
                current->edgeLabels[idx] = string(1, label[j]);
                current = newNode;
            }
            decompressRecursive(current);
        }
    }

public:
    CompressedTrie() {
        root = new TrieNode();
    }

    ~CompressedTrie() {
        delete root;
    }

    void insert(const string& word_raw) {
        string word;
        for (char ch : word_raw) {
            if (is_alpha_char(ch)) word += to_lower_char(ch);
        }
        if (!word.empty()) insert(root, word);
    }

    void printAllWords() {
        vector<string> result;
        collect(root, "", result);
        cout << "Слова в Trie:\n";
        for (const string& w : result) {
            cout << w << endl;
        }
    }

    void printFilteredWordsToFile(const string& filename, int K, char cmp) {
        vector<string> result;
        collectFilteredWordsRecursive(root, "", result, K, cmp);

        ofstream outFile(filename);
        if (!outFile) {
            cerr << "Не удалось открыть файл '" << filename << "' для записи\n";
            return;
        }

        for (const string& word : result)
            outFile << word << '\n';
        outFile.close();
    }

    void decompress() {
        decompressRecursive(root);
    }
};

int main() {
    setlocale(LC_ALL, "rus");
    CompressedTrie trie;
    ifstream file("file.txt");
    if (!file) {
        cerr << "Не удалось открыть файл file.txt\n";
        return 1;
    }

    string word;
    while (file >> word) {
        trie.insert(word);
    }

    trie.printAllWords();

    int K;
    char cmp;
    cout << "\nВведите длину K и знак (<,>,=): ";
    cin >> K >> cmp;
    trie.printFilteredWordsToFile("final.txt", K, cmp);

    cout << "\nРазжатие дерева...\n";
    trie.decompress();
    trie.printAllWords();
}
