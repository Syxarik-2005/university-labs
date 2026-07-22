#include <iostream>
#include <fstream>
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <string>
#include <algorithm>
#include <memory>

class TrieNode {
public:
    std::unordered_map<char, std::shared_ptr<TrieNode>> children;
    bool isEndOfWord;
    int duplicates;

    TrieNode() : isEndOfWord(false), duplicates(0) {}
    virtual ~TrieNode() = default;

    // Виртуальные методы для поддержки сжатого узла
    virtual const std::string& getFragment() const {
        static const std::string empty;
        return empty;
    }
    virtual bool isCompressed() const { return false; }
};

class CompressedTrieNode : public TrieNode {
public:
    std::string fragment;

    CompressedTrieNode(const std::string& frag = "")
        : fragment(frag) {
    }

    const std::string& getFragment() const override {
        return fragment;
    }
    bool isCompressed() const override { return true; }
};

class Trie {
private:
    std::shared_ptr<TrieNode> root;
    bool isCompressed = false;

    bool removeWordsWithLetters(
        std::shared_ptr<TrieNode> node,
        const std::unordered_set<char>& forbiddenLetters,
        std::string& currentWord,
        std::unordered_set<std::string>& deletedWords
    ) {
        bool hasForbiddenLetter = false;

        // Для сжатых узлов проверяем весь фрагмент
        if (node->isCompressed()) {
            auto compressedNode = std::static_pointer_cast<CompressedTrieNode>(node);
            for (char c : compressedNode->getFragment()) {
                if (forbiddenLetters.count(c)) {
                    hasForbiddenLetter = true;
                    break;
                }
            }
        }
        else {
            for (char c : currentWord) {
                if (forbiddenLetters.count(c)) {
                    hasForbiddenLetter = true;
                    break;
                }
            }
        }

        if (node->isEndOfWord && hasForbiddenLetter) {
            deletedWords.insert(currentWord);
            node->isEndOfWord = false;
            node->duplicates = 0;
        }

        if (node->isCompressed()) {
            auto compressedNode = std::static_pointer_cast<CompressedTrieNode>(node);
            std::string originalWord = currentWord;
            currentWord += compressedNode->getFragment();

            for (auto it = compressedNode->children.begin(); it != compressedNode->children.end(); ) {
                bool childHasForbidden = removeWordsWithLetters(it->second, forbiddenLetters, currentWord, deletedWords);

                if (childHasForbidden && !it->second->isEndOfWord && it->second->children.empty()) {
                    it = compressedNode->children.erase(it);
                }
                else {
                    ++it;
                }
            }

            currentWord = originalWord;
        }
        else {
            for (auto it = node->children.begin(); it != node->children.end(); ) {
                char c = it->first;
                currentWord.push_back(c);

                bool childHasForbidden = removeWordsWithLetters(it->second, forbiddenLetters, currentWord, deletedWords);

                if (childHasForbidden && !it->second->isEndOfWord && it->second->children.empty()) {
                    it = node->children.erase(it);
                }
                else {
                    ++it;
                }

                currentWord.pop_back();
            }
        }

        return hasForbiddenLetter;
    }

    void traverseAndCollect(std::shared_ptr<TrieNode> node, std::string& currentWord, std::vector<std::string>& words) {
        if (node->isEndOfWord) {
            words.push_back(currentWord + (node->duplicates > 0 ? " (" + std::to_string(node->duplicates) + ")" : ""));
        }

        if (node->isCompressed()) {
            auto compressedNode = std::static_pointer_cast<CompressedTrieNode>(node);
            std::string originalWord = currentWord;
            currentWord += compressedNode->getFragment();

            for (auto& pair : compressedNode->children) {
                traverseAndCollect(pair.second, currentWord, words);
            }

            currentWord = originalWord;
        }
        else {
            for (auto& pair : node->children) {
                currentWord.push_back(pair.first);
                traverseAndCollect(pair.second, currentWord, words);
                currentWord.pop_back();
            }
        }
    }

    std::shared_ptr<TrieNode> compressTrie(std::shared_ptr<TrieNode> node, char currentChar) {
        if (node->children.size() == 1 && !node->isEndOfWord) {
            std::string fragment;
            fragment += currentChar;

            auto currentNode = node;
            while (currentNode->children.size() == 1 && !currentNode->isEndOfWord) {
                auto nextChar = currentNode->children.begin()->first;
                fragment += nextChar;
                currentNode = currentNode->children[nextChar];
            }

            auto compressedNode = std::make_shared<CompressedTrieNode>(fragment);
            compressedNode->isEndOfWord = currentNode->isEndOfWord;
            compressedNode->duplicates = currentNode->duplicates;

            for (auto& child : currentNode->children) {
                compressedNode->children[child.first] = compressTrie(child.second, child.first);
            }

            return compressedNode;
        }
        else {
            auto newNode = std::make_shared<TrieNode>();
            newNode->isEndOfWord = node->isEndOfWord;
            newNode->duplicates = node->duplicates;

            for (auto& child : node->children) {
                newNode->children[child.first] = compressTrie(child.second, child.first);
            }

            return newNode;
        }
    }

    std::shared_ptr<TrieNode> decompressTrie(std::shared_ptr<TrieNode> node) {
        if (node->isCompressed()) {
            auto compressedNode = std::static_pointer_cast<CompressedTrieNode>(node);
            auto newRoot = std::make_shared<TrieNode>();
            auto currentNode = newRoot;

            for (size_t i = 0; i < compressedNode->getFragment().size(); ++i) {
                char c = compressedNode->getFragment()[i];
                currentNode->children[c] = std::make_shared<TrieNode>();
                currentNode = currentNode->children[c];

                if (i == compressedNode->getFragment().size() - 1) {
                    currentNode->isEndOfWord = compressedNode->isEndOfWord;
                    currentNode->duplicates = compressedNode->duplicates;
                }
            }

            for (auto& child : compressedNode->children) {
                auto decompressedChild = decompressTrie(child.second);
                currentNode->children[child.first] = decompressedChild;
            }

            return newRoot;
        }
        else {
            auto newNode = std::make_shared<TrieNode>();
            newNode->isEndOfWord = node->isEndOfWord;
            newNode->duplicates = node->duplicates;

            for (auto& child : node->children) {
                newNode->children[child.first] = decompressTrie(child.second);
            }

            return newNode;
        }
    }

public:
    Trie() : root(std::make_shared<TrieNode>()) {}

    void insert(const std::string& word) {
        if (isCompressed) {
            decompress();
        }

        auto node = root;
        for (char c : word) {
            if (!node->children.count(c)) {
                node->children[c] = std::make_shared<TrieNode>();
            }
            node = node->children[c];
        }
        node->isEndOfWord = true;
        node->duplicates++;
    }

    bool search(const std::string& word, int& duplicates) {
        auto node = root;
        size_t pos = 0;

        while (pos < word.length()) {
            if (node->isCompressed()) {
                auto compressedNode = std::static_pointer_cast<CompressedTrieNode>(node);
                const std::string& fragment = compressedNode->getFragment();

                if (word.substr(pos, fragment.length()) != fragment) {
                    return false;
                }

                pos += fragment.length();
                if (pos == word.length()) {
                    duplicates = compressedNode->duplicates;
                    return compressedNode->isEndOfWord;
                }

                char nextChar = word[pos];
                if (!compressedNode->children.count(nextChar)) {
                    return false;
                }
                node = compressedNode->children[nextChar];
                pos++;
            }
            else {
                char c = word[pos];
                if (!node->children.count(c)) {
                    return false;
                }
                node = node->children[c];
                pos++;
            }
        }

        duplicates = node->duplicates;
        return node->isEndOfWord;
    }

    void removeWordsWithLetters(const std::unordered_set<char>& forbiddenLetters, const std::string& outputFile) {
        if (isCompressed) {
            decompress();
        }

        std::unordered_set<std::string> deletedWords;
        std::string currentWord;
        removeWordsWithLetters(root, forbiddenLetters, currentWord, deletedWords);

        std::ofstream outFile(outputFile);
        for (const auto& word : deletedWords) {
            outFile << word << "\n";
        }
        outFile.close();
    }

    void printAllWords() {
        std::vector<std::string> words;
        std::string currentWord;
        traverseAndCollect(root, currentWord, words);
        std::sort(words.begin(), words.end());
        for (const auto& word : words) {
            std::cout << word << "\n";
        }
    }

    void compress() {
        if (isCompressed) return;

        auto newRoot = std::make_shared<TrieNode>();
        for (auto& child : root->children) {
            newRoot->children[child.first] = compressTrie(child.second, child.first);
        }
        root = newRoot;
        isCompressed = true;
    }

    void decompress() {
        if (!isCompressed) return;

        root = decompressTrie(root);
        isCompressed = false;
    }

    bool isCurrentlyCompressed() const {
        return isCompressed;
    }
};

int main() {
    Trie trie;

    std::ifstream inputFile("input.txt");
    std::string word;
    while (inputFile >> word) {
        word.erase(std::remove_if(word.begin(), word.end(), [](char c) {
            return !isalpha(static_cast<unsigned char>(c));
            }), word.end());

        if (!word.empty()) {
            std::transform(word.begin(), word.end(), word.begin(), ::tolower);
            trie.insert(word);
        }
    }

    std::unordered_set<char> forbiddenLetters = { 'a', 'b', 'c' };
    trie.removeWordsWithLetters(forbiddenLetters, "deleted_words.txt");

    std::cout << "The remaining words in the trie:\n";
    trie.printAllWords();

    trie.compress();
    std::cout << "Trie compressed. Current state: " << (trie.isCurrentlyCompressed() ? "compressed" : "uncompressed") << "\n";
    trie.printAllWords();

    trie.decompress();
    std::cout << "Trie decompressed. Current state: " << (trie.isCurrentlyCompressed() ? "compressed" : "uncompressed") << "\n";
    trie.printAllWords();

    return 0;
}