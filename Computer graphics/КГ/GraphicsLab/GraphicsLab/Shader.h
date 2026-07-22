#pragma once
#include <string>
#include <glm/glm.hpp>

class Shader
{
public:
    // Конструктор теперь принимает исходный код, а не пути к файлам
    Shader(const char* vertexSource, const char* fragmentSource);
    ~Shader();
    void use() const;
    void setMat4(const std::string& name, const glm::mat4& mat) const;
    void setVec3(const std::string& name, const glm::vec3& value) const;
private:
    unsigned int m_ID;
};