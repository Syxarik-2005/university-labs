#include <iostream>
#include <cmath>

using namespace std;

int main()
{
    setlocale(LC_ALL, "rus");

    int n = 7;
    double x[] = { 20,30,40,50,60,70,80 };
    //double mu[] = { 0.0,0.2,0.7,1.0,0.6,0.3,0.0 };
    double mu[] = { 0.0,0.2,0.7,1.0,0.1,0.8,0.0 };
    cout << "Характеристики:\n";

    cout << "Носитель: ";
    for (int i = 0; i < n; i++) if (mu[i] > 0) cout << x[i] << " ";
    cout << endl;

    cout << "Ядро: ";
    for (int i = 0; i < n; i++) if (mu[i] == 1.0) cout << x[i] << " ";
    cout << endl;

    cout << "Точки перехода (0.5): ";
    for (int i = 0; i < n; i++) if (mu[i] == 0.5) cout << x[i] << " ";
    cout << endl;

    bool normal = false; // нормальность
    for (int i = 0; i < n; i++) if (mu[i] == 1.0) normal=true;
    cout << "Нормальное? " << (normal ? "Да" : "Нет") << endl;

    bool isUnimodal = true; // унимодальность
    bool falling = false; // начали спускаться?
    for (int i = 1; i < n; i++) {
        if (mu[i] < mu[i - 1]) falling = true; //начало спуска
        
        if (mu[i] > mu[i - 1] && falling == true) {
            isUnimodal = false;
            break;
        }
    }
    cout << "Унимодальное? " << (isUnimodal ? "Да" : "Нет") << endl;

    double alpha = 0.6;
    cout << "Альфа срез (" << alpha << "): ";
    for (int i = 0; i < n; i++) if (mu[i] >= alpha) cout << x[i] << " ";
    cout << "\n\n";

    cout << "МЕТРИКИ\n";
    double linear_dist = 0;
    double euclid_dist = 0;

    cout << "Ближайшее четкое подмножество: ";
    for (int i = 0; i < n; i++) {
        // Четкое множество: если > 45 то 1, иначе 0
        double crisp = (mu[i] > 0.5) ? 1.0 : 0.0;
        double diff = mu[i] - crisp;
        cout << x[i] << "/" << crisp << " ";
        linear_dist += fabs(diff);
        euclid_dist += (diff * diff);
    }
    euclid_dist = sqrt(euclid_dist);
    cout << "Линейное расстояние: " << linear_dist << endl;
    cout << "Евклидово расстояние: " << euclid_dist << endl;

    cout << "Индексы нечеткости: ";
    double linear_index = (2.0 * linear_dist) / n;
    double euclid_index = (2.0 * euclid_dist) / sqrt(n);
    cout << "Линейный индекс: " << linear_index << endl;
    cout << "Квадратичный индекс: " << euclid_index << endl;
}

