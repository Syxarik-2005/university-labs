#include <iostream>
#include <vector>
#include <string>
#include <numeric>
#include <iomanip>
#include <algorithm>
#include <cstdlib> 
#include <ctime>   

using namespace std;

const int INF = 1e9; // Бесконечность для пустых потенциалов

// Функция для красивого вывода обычных матриц (тарифов)
void print_matrix(const string& title, const vector<vector<int>>& matrix) {
    cout << "\n--- " << title << " ---\n";
    for (const auto& row : matrix) {
        for (int val : row) {
            cout << setw(5) << val;
        }
        cout << "\n";
    }
}

// Проверка, является ли клетка базисной (нужно объявить ДО функции print_alloc_matrix)
bool is_basic(int r, int c, const vector<pair<int, int>>& basic_cells) {
    for (const auto& cell : basic_cells) {
        if (cell.first == r && cell.second == c) return true;
    }
    return false;
}

// Вывод плана перевозок (пустые клетки заменяются на прочерк)
void print_alloc_matrix(const string& title, const vector<vector<int>>& matrix, const vector<pair<int, int>>& basic_cells) {
    cout << "\n--- " << title << " ---\n";
    for (int r = 0; r < matrix.size(); ++r) {
        for (int c = 0; c < matrix[0].size(); ++c) {
            if (is_basic(r, c, basic_cells)) {
                // Если клетка в базисе, выводим её значение (даже если там 0)
                cout << setw(5) << matrix[r][c];
            }
            else {
                // Если клетка пустая (не базисная), выводим прочерк
                cout << setw(5) << "-";
            }
        }
        cout << "\n";
    }
}


void solve_transportation(vector<int> supply, vector<int> demand, vector<vector<int>> costs) {
    // 1. Проверка на баланс
    int sum_s = accumulate(supply.begin(), supply.end(), 0);
    int sum_d = accumulate(demand.begin(), demand.end(), 0);

    if (sum_s > sum_d) {
        cout << "\nЗадача открытая. Запасы (" << sum_s << ") > Потребности (" << sum_d << "). Добавляем фиктивного потребителя.\n";
        demand.push_back(sum_s - sum_d);
        for (auto& row : costs) {
            row.push_back(0); // Тарифы к нему = 0
        }
    }
    else if (sum_d > sum_s) {
        cout << "\nЗадача открытая. Потребности (" << sum_d << ") > Запасы (" << sum_s << "). Добавляем фиктивного поставщика.\n";
        supply.push_back(sum_d - sum_s);
        costs.push_back(vector<int>(demand.size(), 0));
    }
    else {
        cout << "\nЗадача закрытая (сбалансированная).\n";
    }

    int m = supply.size();
    int n = demand.size();

    print_matrix("Матрица тарифов (С)", costs);

    // 2. Построение опорного плана (Северо-западный угол)
    vector<vector<int>> alloc(m, vector<int>(n, 0));
    vector<pair<int, int>> basic_cells;

    vector<int> s = supply;
    vector<int> d = demand;
    int i = 0, j = 0;

    while (i < m && j < n) {
        int qty = min(s[i], d[j]); // берем минимум из запаса и потребности
        alloc[i][j] = qty; // записываем груз в план
        basic_cells.push_back({ i, j }); // запоминаем, что клетка стала базисной
        s[i] -= qty; // вычитаем розданное
        d[j] -= qty;

        // Обработка вырожденности (когда одновременно обнуляются и запас, и потребность)
        if (s[i] == 0 && d[j] == 0) {
            if (i == m - 1 && j == n - 1) break; // конец таблицы
            i++; // Сдвигаемся вниз, оставляя фиктивный базисный 0
        }
        else if (s[i] == 0) {
            i++; // Если кончился только запас - идем вниз
        }
        else {
            j++; // Если кончилась только потребность - идем вправо
        }
    }

    print_alloc_matrix("Опорный план (СЗУ)", alloc, basic_cells);

    // 3. Метод потенциалов
    int iteration = 1;
    while (true) {
        cout << "\n=== Итерация " << iteration << " (Метод потенциалов) ===\n";

        // 3.1 Расчет потенциалов u (альфа) и v (бета)
        vector<int> u(m, INF);
        vector<int> v(n, INF);
        u[0] = 0; // альфа1 = 0

        bool changed = true;
        while (changed) {
            changed = false;
            for (const auto& cell : basic_cells) { // бегаем по базисным клеткам и решаем ui+vj=cij
                int r = cell.first;
                int c = cell.second;
                if (u[r] != INF && v[c] == INF) {
                    v[c] = costs[r][c] - u[r]; // Нашли бету через альфу
                    changed = true;
                }
                else if (v[c] != INF && u[r] == INF) {
                    u[r] = costs[r][c] - v[c]; // Нашли альфу через бету
                    changed = true;
                }
            }
        }

        cout << "Потенциалы поставщиков (u): ";
        for (int val : u) cout << val << " ";
        cout << "\nПотенциалы потребителей (v): ";
        for (int val : v) cout << val << " ";
        cout << "\n";

        // 3.2 Расчет оценок свободных клеток (дельты) min сij - (ai + bj)
        int max_penalty = 0;
        pair<int, int> entering_cell = { -1, -1 };

        for (int r = 0; r < m; ++r) {
            for (int c = 0; c < n; ++c) {
                if (!is_basic(r, c, basic_cells)) {
                    int delta = u[r] + v[c] - costs[r][c];
                    if (delta > max_penalty) {
                        max_penalty = delta;
                        entering_cell = { r, c };
                    }
                }
            }
        }

        if (entering_cell.first == -1) {
            cout << "Все оценки <= 0. План оптимален!\n";
            break;
        }

        cout << "Максимальная оценка: " << max_penalty << " в клетке (" << entering_cell.first << ", " << entering_cell.second << "). Строим цикл.\n";

        // 3.3 Построение цикла
        vector<pair<int, int>> cycle_nodes = basic_cells;
        cycle_nodes.push_back(entering_cell);

        // Удаляем "тупики" (вершины, у которых нет пары по строке или столбцу)
        while (true) {
            vector<pair<int, int>> to_remove;
            for (const auto& cell : cycle_nodes) {
                int row_count = 0, col_count = 0;
                for (const auto& other : cycle_nodes) {
                    if (other.first == cell.first) row_count++;
                    if (other.second == cell.second) col_count++;
                }
                // Если у клетки нет соседей по строке или по столбцу в нашем наборе - 
                // значит, она не может быть углом цикла. Выбрасываем её!
                if (row_count == 1 || col_count == 1) {
                    to_remove.push_back(cell);
                }
            }
            if (to_remove.empty()) break;
            for (const auto& cell : to_remove) {
                cycle_nodes.erase(remove(cycle_nodes.begin(), cycle_nodes.end(), cell), cycle_nodes.end());
            }
        }

        // Упорядочиваем цикл (+, -, +, - ...)
        vector<pair<int, int>> ordered_cycle;
        ordered_cycle.push_back(entering_cell);
        pair<int, int> current = entering_cell;
        bool look_for_row = true;

        while (ordered_cycle.size() < cycle_nodes.size()) {
            for (const auto& cell : cycle_nodes) {
                // Если клетки еще нет в упорядоченном цикле
                if (find(ordered_cycle.begin(), ordered_cycle.end(), cell) == ordered_cycle.end()) {
                    if (look_for_row && cell.first == current.first) {
                        ordered_cycle.push_back(cell);
                        current = cell;
                        look_for_row = false;
                        break;
                    }
                    else if (!look_for_row && cell.second == current.second) {
                        ordered_cycle.push_back(cell);
                        current = cell;
                        look_for_row = true;
                        break;
                    }
                }
            }
        }

        // 3.4 Сдвиг по циклу
        int theta = INF;
        pair<int, int> leaving_cell = { -1, -1 };

        // Ищем минимальное значение среди "минусовых" клеток (нечетные индексы: 1, 3, 5...)
        for (size_t k = 1; k < ordered_cycle.size(); k += 2) {
            int r = ordered_cycle[k].first;
            int c = ordered_cycle[k].second;
            if (alloc[r][c] < theta) {
                theta = alloc[r][c];
                leaving_cell = ordered_cycle[k];
            }
        }

        cout << "Величина сдвига (theta): " << theta << "\n";

        // Пересчитываем план
        for (size_t k = 0; k < ordered_cycle.size(); ++k) {
            int r = ordered_cycle[k].first;
            int c = ordered_cycle[k].second;
            if (k % 2 == 0) {
                alloc[r][c] += theta; // Плюсовые вершины
            }
            else {
                alloc[r][c] -= theta; // Минусовые вершины
            }
        }

        // Обновляем список базисных клеток (убираем ТОЛЬКО ОДНУ выбывшую, чтобы сохранить базис)
        basic_cells.erase(find(basic_cells.begin(), basic_cells.end(), leaving_cell));
        basic_cells.push_back(entering_cell);

        print_alloc_matrix("Новый план после итерации " + to_string(iteration), alloc, basic_cells);
        iteration++;
    }

    // Вычисляем итоговую стоимость
    int total_cost = 0;
    for (int r = 0; r < m; ++r) {
        for (int c = 0; c < n; ++c) {
            if (is_basic(r, c, basic_cells)) {
                total_cost += alloc[r][c] * costs[r][c];
            }
        }
    }

    cout << "\n>>> Итоговая минимальная стоимость: " << total_cost << " <<<\n";
}

int main() {
    setlocale(LC_ALL, "Russian");
    srand(time(0));

    vector<int> supply;
    vector<int> demand;
    vector<vector<int>> costs;

    int choice;
    cout << "Выберите режим работы программы:\n";
    cout << "1 - Использовать тестовый пример (из домашней работы)\n";
    cout << "2 - Сгенерировать случайную задачу\n";
    cout << "Ваш выбор: ";
    cin >> choice;

    if (choice == 2) {
        int m, n;
        cout << "Введите количество поставщиков (строк): ";
        cin >> m;
        cout << "Введите количество потребителей (столбцов): ";
        cin >> n;

        supply.resize(m);
        cout << "\nСгенерированные запасы поставщиков: ";
        for (int i = 0; i < m; ++i) {
            supply[i] = rand() % 90 + 10;
            cout << supply[i] << " ";
        }

        demand.resize(n);
        cout << "\nСгенерированные потребности клиентов: ";
        for (int j = 0; j < n; ++j) {
            demand[j] = rand() % 90 + 10;
            cout << demand[j] << " ";
        }
        cout << "\n";

        costs.resize(m, vector<int>(n));
        for (int i = 0; i < m; ++i) {
            for (int j = 0; j < n; ++j) {
                costs[i][j] = rand() % 20 + 1;
            }
        }
    }
    else {
        cout << "\nИспользуется пример из домашней работы...\n";
        // Запасы поставщиков (a)
        supply = { 30, 50, 40 };

        // Потребности клиентов (b)
        demand = { 30, 50, 20, 20 };

        // Матрица тарифов (c)
        costs = {
            {2, 5, 3, 1},
            {4, 2, 6, 5},
            {3, 8, 1, 4}
        };
    }

    solve_transportation(supply, demand, costs);
    return 0;
}