#pragma once
#include <glm/glm.hpp>
#include <glm/gtc/matrix_transform.hpp>

enum Camera_Movement { FORWARD, BACKWARD, LEFT, RIGHT };

// Класс 3D-камеры
class Camera3D
{
public:
    glm::vec3 Position; // позиция камеры
    // направления
    glm::vec3 Front;
    glm::vec3 Up;
    glm::vec3 Right;
    glm::vec3 WorldUp;
    float Yaw;
    float Pitch;
    float MovementSpeed;
    float MouseSensitivity;

    Camera3D(glm::vec3 position = glm::vec3(0.0f, 0.0f, 0.0f));
    glm::mat4 GetViewMatrix(); // создает матрицу вида с помощью функции glm::lookAt
    /*Эта матрица передается в шейдер, чтобы преобразовать мировые координаты в координаты относительно камеры.
    Вращение камеры реализовано через изменение углов Эйлера (Yaw и Pitch) в ответ на движение мыши. 
    Также в главном цикле я создаю матрицу проекции с помощью glm::perspective, которая создает эффект глубины."*/
    void ProcessKeyboard(Camera_Movement direction, float deltaTime);
    void ProcessMouseMovement(float xoffset, float yoffset, bool constrainPitch = true);
private:
    void updateCameraVectors();
};
/*Вся математика преобразований и освещения выполняется в шейдерах на GPU. У меня есть вершинный шейдер, который принимает на вход атрибуты вершины (позицию и нормаль) 
и умножает позицию на матрицы MVP, чтобы получить финальные координаты gl_Position. Затем фрагментный шейдер получает данные от вершинного 
(например, позицию пикселя в мире и его нормаль) и, используя информацию об источнике света, рассчитывает итоговый цвет пикселя.*/