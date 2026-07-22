#include <iostream>
#include <string>
using namespace std;

enum State {
    START,
    A, B, C,
    DASH_A, DASH_B, DASH_C,
    ERROR
};

// Проверка допустимости символа
bool is_valid_char(char ch) {
    return ch == 'a' || ch == 'b' || ch == 'c' || ch == '-';
}

bool check_string(const string& str) {
    State state = START;
    for (size_t i = 0; i < str.length(); ++i) {
        char ch = str[i];
        if (!is_valid_char(ch)) {
            cout << "Ошибка: недопустимый символ '" << ch << "' на позиции " << i << endl;
            return false;
        }

        switch (state) {
        case START:
            if (ch == 'a') state = A;
            else if (ch == 'b') state = B;
            else if (ch == 'c') state = C;
            else state = ERROR;
            break;

        case A:
            if (ch == '-') state = DASH_A;
            else if (ch == 'a') state = ERROR; // повтор без "-"
            else if (ch == 'b') state = B;
            else if (ch == 'c') state = C;
            break;

        case B:
            if (ch == '-') state = DASH_B;
            else if (ch == 'b') state = ERROR;
            else if (ch == 'a') state = A;
            else if (ch == 'c') state = C;
            break;

        case C:
            if (ch == '-') state = DASH_C;
            else if (ch == 'c') state = ERROR;
            else if (ch == 'a') state = A;
            else if (ch == 'b') state = B;
            break;

        case DASH_A:
            if (ch == 'a') state = A;
            else state = ERROR;
            break;

        case DASH_B:
            if (ch == 'b') state = B;
            else state = ERROR;
            break;

        case DASH_C:
            if (ch == 'c') state = C;
            else state = ERROR;
            break;

        default:
            state = ERROR;
            break;
        }

        if (state == ERROR) {
            cout << "Ошибка в позиции " << i << " при обработке символа '" << ch << "'" << endl;
            return false;
        }
    }

    if (state == A || state == B || state == C) {
        return true;            // строка корректна
    }
    else {
        cout << "Ошибка: строка завершается некорректно." << endl;
        return false;
    }
}

int main() {
    setlocale(LC_ALL, "rus");
    string input;
    cout << "Введите строку: ";
    cin >> input;

    if (check_string(input)) {
        cout << "Строка лексически корректна!" << endl;
    }
    else {
        cout << "Строка содержит ошибки!" << endl;
    }

}
