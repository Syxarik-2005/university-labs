#include <iostream>
#include <string>
#include <cctype>
using namespace std;

int main()
{
    setlocale(LC_ALL, "rus");
    int n;
    cout << "Введите количество слов: ";
    cin >> n;
    int letter_count[26] = { 0 };

    for (int i = 0; i < n; i++) {
        string word;
        cout << "Введите слово " << i + 1 << ": ";
        cin >> word;
        bool used[26] = { false };

        for (int j = 0; j < word.length(); j++) {
            char c = tolower(word[j]);
            if (isalpha(c)) {
                int index = c - 'a';
                if (!used[index]) {
                    letter_count[index]++;
                    used[index] = true;
                }
            }
        }
    }

    cout << "Буквы из слов: ";
    for (int i = 0; i < 26; i++) {
        if (letter_count[i] == n) {
            cout << char(i + 'a') << " ";
        }
    }

}

