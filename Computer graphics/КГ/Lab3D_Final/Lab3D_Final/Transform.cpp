#include "Transform.h"
#include <cmath> // Для sin и cos


// 1. Матрица Переноса (Translation)
glm::mat4 createTranslationMatrix(const glm::vec3& T) {
    glm::mat4 matrix(1.0f); // Единичная матрица
    // В 4-м столбце хранятся смещения
    matrix[3][0] = T.x;
    matrix[3][1] = T.y;
    matrix[3][2] = T.z;
    return matrix;
}

// 2. Матрица Масштабирования (Scaling)
glm::mat4 createScaleMatrix(const glm::vec3& S) {
    glm::mat4 matrix(1.0f);
    // На диагонали хранятся коэффициенты масштаба
    matrix[0][0] = S.x;
    matrix[1][1] = S.y;
    matrix[2][2] = S.z;
    return matrix;
}

// 3. Матрицы Вращения (Rotation) для каждой оси отдельно
// Вращение вокруг X
glm::mat4 createRotationX(float angleDegrees) {
    float rad = glm::radians(angleDegrees);
    float c = cos(rad);
    float s = sin(rad);
    glm::mat4 matrix(1.0f);
    matrix[1][1] = c;
    matrix[1][2] = s;
    matrix[2][1] = -s;
    matrix[2][2] = c;
    return matrix;
}

// Вращение вокруг Y
glm::mat4 createRotationY(float angleDegrees) {
    float rad = glm::radians(angleDegrees);
    float c = cos(rad);
    float s = sin(rad);
    glm::mat4 matrix(1.0f);
    matrix[0][0] = c;
    matrix[0][2] = -s;
    matrix[2][0] = s;
    matrix[2][2] = c;
    return matrix;
}

// Вращение вокруг Z
glm::mat4 createRotationZ(float angleDegrees) {
    float rad = glm::radians(angleDegrees);
    float c = cos(rad);
    float s = sin(rad);
    glm::mat4 matrix(1.0f);
    matrix[0][0] = c;
    matrix[0][1] = s;
    matrix[1][0] = -s;
    matrix[1][1] = c;
    return matrix;
}

// --- РЕАЛИЗАЦИЯ МЕТОДОВ КЛАССА ---

Transform::Transform(glm::vec3 pos, glm::vec3 rot, glm::vec3 scale)
    : Position(pos), Rotation(rot), Scale(scale) {
}

glm::mat4 Transform::getModelMatrix()
{
    // Создаем все матрицы вручную
    glm::mat4 T = createTranslationMatrix(Position);

    glm::mat4 R_x = createRotationX(Rotation.x);
    glm::mat4 R_y = createRotationY(Rotation.y);
    glm::mat4 R_z = createRotationZ(Rotation.z);

    // Объединяем вращения (порядок: Y -> X -> Z, но может быть любым)
    glm::mat4 RotationMatrix = R_y * R_x * R_z;

    glm::mat4 S = createScaleMatrix(Scale);

    // Итоговая матрица: Сначала Scale, потом Rotate, потом Translate
    // (читается справа налево: T * R * S)
    return T * RotationMatrix * S;
}