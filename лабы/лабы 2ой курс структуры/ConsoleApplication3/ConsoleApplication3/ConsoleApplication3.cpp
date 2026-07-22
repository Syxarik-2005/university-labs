#include <iostream>
#include <fstream>
#include "Trie.h"
#include "CompTree.h"

using namespace std;

int main() {
    Trie<char> trie;

    trie.insert("apple");
    trie.insert("app");
    trie.insert("banana");
    trie.insert("band");
    trie.insert("bandana");

    cout << "Trie print:\n";
    trie.print();

    cout << "\nSearch 'app': " << trie.search("app") << "\n";
    cout << "Search 'bandana': " << trie.search("bandana") << "\n";
    cout << "Search 'bandage': " << trie.search("bandage") << "\n";

    trie.remove("band");
    cout << "\nTrie after removing 'band':\n";
    trie.print();

    ofstream fout("task2_out.txt");
    trie.task2(fout, 4, "<");  // вывести все слова длиной < 4
    fout.close();

    // Сжатое дерево
    CompTree<char> ctree;
    ctree.insert("apple");
    ctree.insert("app");
    ctree.insert("banana");
    ctree.insert("band");
    ctree.insert("bandana");

    cout << "\nCompressed Trie print:\n";
    ctree.print();

    cout << "\nSearch 'app' in compressed: " << ctree.search("app") << "\n";
    cout << "Search 'bandana' in compressed: " << ctree.search("bandana") << "\n";

    ctree.remove("band");
    cout << "\nCompressed Trie after removing 'band':\n";
    ctree.print();

    return 0;
}
