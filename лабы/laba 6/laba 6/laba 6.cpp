// Сформируйте массив из лучших учеников школы, то есть из учеников,  
// не имеющих отметок ниже "четырех" и по сумме баллов не уступающих  
// другим ученикам своего класса
#include <iostream>  
#include <string>  
using namespace std;

struct Student {
    string name;
    string surname;
    int grade;
    int marks[5];
};

Student* readStudents(Student* students, int studentsCount) {
    for (int i = 0; i < studentsCount; ++i) {
        cout << "Введите имя, фамилию, класс и оценки для ученика " << i + 1 << ": ";
        cin >> students[i].name >> students[i].surname >> students[i].grade;
        for (int j = 0; j < 5; ++j) {
            cin >> students[i].marks[j];
        }
    }
    return students;
}

bool isExcellentStudent(Student student) {
    for (int i = 0; i < 5; ++i) {
        if (student.marks[i] < 4) {
            return false;
        }
    }
    return true;
}

bool isBestInClass(Student student, Student students[], int studentsCount) {
    int studentSum = 0;
    for (int j = 0; j < 5; ++j) {
        studentSum += student.marks[j];
    }

    for (int i = 0; i < studentsCount; ++i) {
        if (students[i].grade == student.grade && isExcellentStudent(students[i])) {
            int otherStudentSum = 0;
            for (int j = 0; j < 5; ++j) {
                otherStudentSum += students[i].marks[j];
            }
            if ((students[i].name != student.name || students[i].surname != student.surname) && otherStudentSum >= studentSum) {
                return false;
            }
        }
    }
    return true;
}

void writeStudents(Student bestStudents[], int bestStudentsCount) {
    cout << "Лучшие ученики:\n";
    for (int i = 0; i < bestStudentsCount; ++i) {
        cout << "Имя: " << bestStudents[i].name << ", Фамилия: " << bestStudents[i].surname << ", Класс: " << bestStudents[i].grade << "\n";
    }
}

int main() {
    setlocale(LC_ALL, "rus");
    int studentsCount;
    cout << "Введите количество учеников: ";
    cin >> studentsCount;
    Student* students = new Student[studentsCount];
    students = readStudents(students, studentsCount);
    Student bestStudents[studentsCount];
    int bestStudentsCount = 0;
    for (int i = 0; i < studentsCount; ++i) {
        if (isExcellentStudent(students[i]) && isBestInClass(students[i], students, studentsCount)) {
            bestStudents[bestStudentsCount] = students[i];
            bestStudentsCount++;
        }
    }
    writeStudents(bestStudents, bestStudentsCount);
}







/*#include <iostream>
#include <string>
using namespace std;

struct Student {
    string name;
    string surname;
    int grade;
    int marks[5]; 
};

int readStudents(Student students[]) {
    int studentsCount;
    cout << "Введите количество учеников: ";
    cin >> studentsCount;
    for (int i = 0; i < studentsCount; ++i) {
        cout << "Введите имя, фамилию, класс и оценки (через пробел) для ученика " << i + 1 << ": ";
        cin >> students[i].name >> students[i].surname >> students[i].grade;
        for (int j = 0; j < 5; ++j) {
            cin >> students[i].marks[j];
        }
    }
    return studentsCount;
}

bool isExcellentStudent(Student student) {
    for (int i = 0; i < 5; ++i) {
        if (student.marks[i] < 5) {
            return false;
        }
    }
    return true; 
}

bool isBestInClass(Student student, Student students[], int studentsCount) {
    for (int i = 0; i < studentsCount; ++i) {
        if (students[i].grade == student.grade && isExcellentStudent(students[i])) {
            if (students[i].name != student.name || students[i].surname != student.surname) {
                return false;
            }
        }
    }
    return true;
}

void writeStudents(Student bestStudents[], int bestStudentsCount) {
    cout << "Лучшие ученики:\n";
    for (int i = 0; i < bestStudentsCount; ++i) {
        cout << "Имя: " << bestStudents[i].name << ", Фамилия: " << bestStudents[i].surname << ", Класс: " << bestStudents[i].grade << "\n";
    }
}

int main() {
    setlocale(LC_ALL, "rus");
    Student students[100]; 
    int studentsCount = readStudents(students);
    Student bestStudents[10]; 
    int bestStudentsCount = 0;
    for (int i = 0; i < studentsCount; ++i) {
        if (isExcellentStudent(students[i]) && isBestInClass(students[i], students, studentsCount)) {
            bestStudents[bestStudentsCount] = students[i];
            ++bestStudentsCount;
        }
    }
    writeStudents(bestStudents, bestStudentsCount);
}
*/