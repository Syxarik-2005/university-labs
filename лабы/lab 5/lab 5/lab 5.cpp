//Подсчитайте количество различных представлений заданного натурального числа N   
// в виде суммы не менее двух попарно различных положительных слагаемых.  
// Представления, отличающиеся порядком слагаемых, различными не считаются. 

#include <iostream> 
using namespace std;

int countN(int N, int min, int count) {
	if (N == 0 && count >= 2) {
		return 1;
	}
	int total = 0;
	for (int i = min; i <= N; i++) {
		total += countN(N - i, i+1, count + 1); // i заменили i+1
	}
	return total;
}

int main() {
	setlocale(LC_ALL, "rus");
	int N;
	cout << "Введите натуральное число N ";
	cin >> N;
	int result = countN(N, 1, 0);
	cout << "Количество представлений числа " << N << " равно " << result << endl;
}