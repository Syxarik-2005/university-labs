#pragma once
#include <glm/glm.hpp>
#include <glm/gtc/matrix_transform.hpp>

// Класс для Аффинных Преобразований (АП)
class Transform
{
public:
    glm::vec3 Position;
    glm::vec3 Rotation;
    glm::vec3 Scale;
    Transform(glm::vec3 pos = glm::vec3(0.0f), glm::vec3 rot = glm::vec3(0.0f), glm::vec3 scale = glm::vec3(1.0f));
    glm::mat4 getModelMatrix(); // берет эти три значения и с помощью библиотеки GLM создает единую матрицу модели
    //путем перемножения матриц переноса, вращения и масштабирования с помощью функций glm::translate, glm::rotate, glm::scale
};
/*Эта матрица затем используется в шейдере, чтобы переместить вершины куба
из его локальных координат в мировые координаты сцены. Именно изменяя поля Position, Rotation и Scale 
этого класса, я управляю выбранным кубом."*/