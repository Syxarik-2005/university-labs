#include <iostream>
#include <unordered_map> // Словарь для хранения пары "Ключ(буква)-значение(сколько раз встретилась)"
#include <unordered_set> // множество хранящее уникальные элементы
#include <sstream>
#include <string>
using namespace std;

int main()
{
    setlocale(LC_ALL, "rus");
    unordered_map<char, int> letter_count;
    int word_count = 0; string line;
    cout << "Введите слова через пробел ";
    getline(cin, line);
    stringstream ss(line);
    string word;
    while (ss >> word) {
        unordered_set<char> unique_letters;
        for (char c : word) {
            if (isalpha(c)) {
                unique_letters.insert(tolower(c));
            }
        }
        for (char c : unique_letters) {
            letter_count[c]++;
        }
        word_count++;
    }
    
    cout << "Буквы из слов: "; char ch;
    for (const auto& pair : letter_count) {
        char ch = pair.first;
        int count = pair.second;
        if (count == word_count) {
            cout << ch << " ";
        }
    }

}

