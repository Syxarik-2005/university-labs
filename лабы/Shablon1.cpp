//Структура хеш-таблицы и шаблонные функции для неё 

#include <iostream>
#include <vector>
#include <string>
using namespace std;

//Хеш-таблица с ОТКРЫТОЙ индексацией

//Структура узла хеш-таблицы с открытой индексацией
struct Node1 {
	int key;
	int count;
	Node1() : key(-1), count(0){}
};

//Хеш-функция таблицы с открытой индексацией 
int hash_function1(int key, int M) {
	return key % M; //для функции вида h(k) = k mod M.
	//return (int)character % M; (для функии вида: h(c) = (код буквы) mod M) 
	//return word.length() % M; (для функции вида: h(s) = (длина слова) mod M) 
}

// Функция для заполнения хеш-таблицы с открытой индексацией
void fill_hash_table(vector<Node1>& hash_table, const int keys[], int M) {
    for (int i = 0; i < M; ++i) {
        int key = keys[i];
        int index = hash_function1(key, M); 
        while (hash_table[index].count > 0) {
            index = (index + 1) % M; 
        }
        hash_table[index].key = key;
        hash_table[index].count = 1; 
    }
}

// Функция для заполнения хеш-таблицы с открытой индексацией с использованием квадратичного пробирования
void fill_hash_table_quadratic_probing(vector<Node1>& hash_table, const int keys[], int M) {
    for (int i = 0; i < M; ++i) {
        int key = keys[i];
        int initial_index = hash_function1(key, M); 
        int index = initial_index;
        int j = 0; // Счетчик для квадратичного пробирования
        // Квадратичное пробирование
        while (hash_table[index].count > 0) {
            j++;
            index = (initial_index + j * j) % M; 
            if (j >= M) {
                cout << "Хеш-таблица заполнена. Не удалось вставить ключ " << key << endl;
                break;  
            }
        }
        if (j < M) {
            hash_table[index].key = key;
            hash_table[index].count = 1; 
        }
    }
}

// Функция для поиска ключа в хеш-таблице с использованием квадратичного пробирования
int search_hash_table1(const vector<Node1>& hash_table, int search_key) {
    int M = hash_table.size();
    int initial_index = hash_function1(search_key, M); 
    int index = initial_index;
    int j = 0;
    while (hash_table[index].count > 0) {
        if (hash_table[index].key == search_key) {
            return index; 
        }
        j++;
        index = (initial_index + j * j) % M;
        if (j >= M) {
            return -1;
        }
    }
    return -1; 
}

// Вторая хеш-функция (важно: должна быть взаимно простой с размером таблицы M)
int hash_function2(int key, int M) {
    return 7 - (key % 7); // Пример, M обычно простое число.
}

// Функция для заполнения хеш-таблицы с использованием двойного хеширования
void fill_hash_table_double_hashing(vector<Node1>& hash_table, const int keys[], int M) {
    for (int i = 0; i < M; ++i) {
        int key = keys[i];
        int initial_index = hash_function1(key, M); 
        int index = initial_index;
        int j = 0; 
        // Двойное хеширование
        while (hash_table[index].count > 0) {
            j++;
            index = (initial_index + j * hash_function2(key, M)) % M; // Вычисляем следующий индекс с двойным хешированием
            // Проверка, что не произошло зацикливание (таблица может быть полностью заполнена)
            if (j >= M) {
                cout << "Хеш-таблица заполнена. Не удалось вставить ключ " << key << endl;
                break;  
            }
        }
        // Вставляем ключ в найденную свободную ячейку
        if (j < M) { 
            hash_table[index].key = key;
            hash_table[index].count = 1; 
        }
    }
}

// Функция для вывода хеш-таблицы с открытой индексацией 
void print_hash_table(const vector<Node1>& hash_table) {
    int M = hash_table.size();
    cout << "Хеш-таблица (индекс -> ключ):" << endl;
    for (int i = 0; i < M; ++i) {
        cout << "[" << i << "]: ";
        if (hash_table[i].count > 0) {
            cout << hash_table[i].key;
        }
        else {
            cout << "empty";
        }
        cout << endl;
    }
}

// Функция для поиска ключа в хеш-таблице с открытой индексацией 
int search_hash_table(const vector<Node1>& hash_table, int search_key) {
    int M = hash_table.size();
    int index = hash_function1(search_key, M); 
    int original_index = index; 
    while (hash_table[index].count > 0) {
        if (hash_table[index].key == search_key) {
            return index; 
        }
        index = (index + 1) % M; 
        if (index == original_index) {
            return -1;
        }
    }
    return -1; 
}

// Функция для удаления ключа из хеш-таблицы с открытой индексацией 
bool delete_from_hash_table(vector<Node1>& hash_table, int delete_key) {
    int index = search_hash_table(hash_table, delete_key);
    if (index != -1) {
        hash_table[index].count = 0; 
        hash_table[index].key = -1;  
        return true;
    }
    return false; 
}


int main()
{
    //хеш-таблица с открытой индексацией
	setlocale(LC_ALL, "RUS");
    int M = 9; 
    vector<Node1> hash_table(M);
    int keys[] = { 7, 24, 18, 12, 30, 41, 9, 22, 14 };
    // Заполняем хеш-таблицу с использованием квадратичного пробирования
   /* fill_hash_table_quadratic_probing(hash_table, keys, M);*/
    fill_hash_table(hash_table, keys, M); /*- заполнение хеш-таблицы обычным методом */
    print_hash_table(hash_table);
    int search_key = 41;
    int found_index = search_hash_table(hash_table, search_key); /*- поиск обычным методом*/
    //int found_index = search_hash_table1(hash_table, search_key); // поиск с использованием квадратичного пробирования
    if (found_index != -1) {
        cout << "Ключ " << search_key << " найден в индексе: " << found_index << endl;
    }
    else {
        cout << "Ключ " << search_key << " не найден в хеш-таблице." << endl;
    }
    int delete_key = 12;
    if (delete_from_hash_table(hash_table, delete_key)) {
        cout << "Ключ " << delete_key << " удален из хеш-таблицы." << endl;
    }
    else {
        cout << "Ключ " << delete_key << " не найден в хеш-таблице и не был удален." << endl;
    }
    print_hash_table(hash_table);
}


//Хеш-таблица с ЗАКРЫТОЙ индексацией 

#include <iostream>
#include <vector>

using namespace std;

// Структура узла для метода цепочек (закрытая адресация)
struct Node2 {
    int key;
    int count;
    Node2* next;

    Node2(int k) : key(k), count(1), next(nullptr) {}
};

// Хеш-функция
int hash_function(int key, int M) {
    return key % M;
}

// Функция для заполнения хеш-таблицы (метод цепочек)
void fill_hash_table_chaining(vector<Node2*>& hash_table, const int keys[], int num_keys) {
    int M = hash_table.size();

    for (int i = 0; i < num_keys; ++i) {
        int key = keys[i];
        int index = hash_function(key, M);

        // Ищем, есть ли уже такой ключ в цепочке
        Node2* current = hash_table[index];
        Node2* prev = nullptr;
        bool found = false;

        while (current != nullptr) {
            if (current->key == key) {
                current->count++;
                found = true;
                break;
            }
            prev = current;
            current = current->next;
        }

        // Если ключ не найден, добавляем новый узел в начало цепочки
        if (!found) {
            Node2* new_node = new Node2(key);
            new_node->next = hash_table[index]; // Добавляем новый узел в начало цепочки
            hash_table[index] = new_node; // Обновляем начало цепочки
        }
    }
}

// Функция для удаления узла из хеш-таблицы
bool delete_from_hash_table(vector<Node2*>& hash_table, int delete_key) {
    int M = hash_table.size();
    int index = hash_function(delete_key, M);

    Node2* current = hash_table[index];
    Node2* prev = nullptr;

    while (current != nullptr) {
        if (current->key == delete_key) {
            if (prev == nullptr) { // Удаляем первый узел в цепочке
                hash_table[index] = current->next;
            }
            else { // Удаляем узел из середины цепочки
                prev->next = current->next;
            }
            delete current;
            return true; // Узел успешно удален
        }
        prev = current;
        current = current->next;
    }
    return false; // Ключ не найден
}

// Функция для поиска в хеш-таблице
Node2* search_hash_table(const vector<Node2*>& hash_table, int search_key) {
    int M = hash_table.size();
    int index = hash_function(search_key, M);

    Node2* current = hash_table[index];
    while (current != nullptr) {
        if (current->key == search_key) {
            return current; // Ключ найден, возвращаем узел
        }
        current = current->next;
    }
    return nullptr; // Ключ не найден
}

// Функция для вывода хеш-таблицы
void print_hash_table(const vector<Node2*>& hash_table) {
    int M = hash_table.size();
    cout << "Хеш-таблица (индекс -> (ключ:частота)): " << endl;
    for (int i = 0; i < M; ++i) {
        cout << "[" << i << "]: ";
        Node2* current = hash_table[i];
        while (current != nullptr) {
            cout << "(" << current->key << ":" << current->count << ") ";
            current = current->next;
        }
        cout << endl;
    }
}

// Функция для подсчета частоты значения
int get_frequency(const vector<Node2*>& hash_table, int search_key) {
    Node2* node = search_hash_table(hash_table, search_key);
    if (node != nullptr) {
        return node->count;
    }
    else {
        return 0; // Ключ не найден
    }
}

// Функция для освобождения памяти, занятой хеш-таблицей
void free_hash_table(vector<Node2*>& hash_table) {
    int M = hash_table.size();
    for (int i = 0; i < M; ++i) {
        Node2* current = hash_table[i];
        while (current != nullptr) {
            Node2* temp = current;
            current = current->next;
            delete temp;
        }
        hash_table[i] = nullptr; // Обнуляем указатель в векторе
    }
}

int main2(){
    setlocale(LC_ALL, "RUS");
    int M = 7; // Размер хеш-таблицы
    vector<Node2*> hash_table(M, nullptr); // Инициализируем вектор указателей на Node*

    int keys[] = {7, 24, 18, 12, 30, 41, 9, 22, 14, 7, 24};
    int num_keys = sizeof(keys) / sizeof(keys[0]);

    // Заполняем хеш-таблицу
    fill_hash_table_chaining(hash_table, keys, num_keys);

    // Выводим хеш-таблицу
    print_hash_table(hash_table);

    // Поиск частоты значения
    int search_key = 7;
    int frequency = get_frequency(hash_table, search_key);
    cout << "Частота ключа " << search_key << ": " << frequency << endl;

    // Удаление узла
    int delete_key = 12;
    if (delete_from_hash_table(hash_table, delete_key)) {
        cout << "Узел с ключом " << delete_key << " удален." << endl;
    }
 else {
  cout << "Узел с ключом " << delete_key << " не найден." << endl;
 }

    // Выводим хеш-таблицу после удаления
    print_hash_table(hash_table);

    // Освобождаем память
    free_hash_table(hash_table);

    return 0;
}
