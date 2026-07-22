#include <string>
using namespace std;

// ќбычный узел trie
struct TrieNode {
    TrieNode* children[26];
    int wordCount;
    bool IsEnd;

    TrieNode() : wordCount(0), IsEnd(false) {
        for (int i = 0; i < 26; ++i) children[i] = nullptr;
    }

    ~TrieNode() {
        for (int i = 0; i < 26; ++i) delete children[i];
    }
};

// —жатый узел
struct CompressedTrieNode {
    string edgeLabels[26]; // пути к дет€м
    CompressedTrieNode* children[26];
    int wordCount;
    bool IsEnd;

    CompressedTrieNode() : wordCount(0), IsEnd(false) {
        for (int i = 0; i < 26; ++i) {
            children[i] = nullptr;
            edgeLabels[i] = "";
        }
    }

    ~CompressedTrieNode() {
        for (int i = 0; i < 26; ++i) delete children[i];
    }
};