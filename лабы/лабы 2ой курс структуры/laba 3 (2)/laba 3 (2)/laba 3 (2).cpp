#include <iostream>
#include <vector>
#include <string>
#include <cctype>
using namespace std;

const int M = 31;

struct HashPair {
    char key;
    int value;
};

class MyHashMap {
    vector<HashPair> table[M];
    int hash(char key) { return key % M; }
public:
    void put(char key) {
        int h = hash(key);
        for (HashPair& pair : table[h]) {
            if (pair.key == key) {
                pair.value++;
                return;
            }
        }
        table[h].push_back({ key,1 });
    }

    int get(char key) {
        int h = hash(key);
        for (HashPair& pair : table[h]) {
            if (pair.key == key) return pair.value;
        }
        return 0;
    }

    void clear() {
        for (int i = 0; i < M; i++) {
            table[i].clear();
        }
    }

    vector<char> keys_with_value(int value) {
        vector<char> result;
        for (int i = 0; i < M; i++) {
            for (HashPair& pair : table[i]) {
                if (pair.value == value) {
                    result.push_back(pair.key);
                }
            }
        }
        return result;
    }

};


int main()
{
    setlocale(LC_ALL, "rus");
    int n;
    cin >> n;
    MyHashMap letter_count;

    for (int i = 0; i < n; i++) {
        string word;
        cout << i + 1 << ": ";
        cin >> word;

        bool used[26] = { false };

        for (char c : word) {
            c = tolower(c);
            if (isalpha(c)) {
                int index = c - 'a';
                if (!used[index]) {
                    letter_count.put(c);
                    used[index] = true;
                }
            }
        }
    }

    vector<char> result = letter_count.keys_with_value(n);
    cout << "Буквы из слов: ";
    for (char c : result) {
        cout << c << " ";
    }

}
