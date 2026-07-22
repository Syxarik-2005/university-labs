#pragma once
#include <glm/glm.hpp> // Нам нужны только базовые типы glm::mat4 и glm::vec3


class Transform {
public:
    glm::vec3 Position;
    glm::vec3 Rotation; // Углы в градусах
    glm::vec3 Scale;

    Transform(glm::vec3 pos = glm::vec3(0.0f), glm::vec3 rot = glm::vec3(0.0f), glm::vec3 scale = glm::vec3(1.0f));
    glm::mat4 getModelMatrix();
};

