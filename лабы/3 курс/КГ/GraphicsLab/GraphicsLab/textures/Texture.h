#pragma once
#include <string>

// Класс для загрузки и управления текстурами
class Texture
{
public:
    Texture(const std::string& path);
    ~Texture();
    void bind(unsigned int slot = 0) const;
    void unbind() const;
private:
    unsigned int m_RendererID;
};