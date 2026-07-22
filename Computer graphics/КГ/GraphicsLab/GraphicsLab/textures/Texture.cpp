#include "Texture.h"
#include <glad/glad.h>
#include <iostream>

// Мы больше НЕ используем stb_image.h!

Texture::Texture(const std::string& path) // Параметр path теперь игнорируется
{
    std::cout << "--- CREATING PROCEDURAL TEXTURE ---" << std::endl;

    // Создаем массив данных для текстуры 2x2 пикселя
    // 4 пикселя, каждый имеет 3 компонента (R, G, B)
    unsigned char data[] = {
        255,   0,   0,   // Верхний-левый: Красный
          0, 255,   0,   // Верхний-правый: Зеленый
          0,   0, 255,   // Нижний-левый: Синий
        255, 255,   0    // Нижний-правый: Желтый
    };

    // Создаем и привязываем текстурный объект
    glGenTextures(1, &m_RendererID);
    glBindTexture(GL_TEXTURE_2D, m_RendererID);

    // Устанавливаем настройки фильтрации.
    // Для таких маленьких текстур лучше использовать GL_NEAREST, чтобы видеть четкие пиксели
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);

    // Загружаем наши данные в видеопамять
    // Обратите внимание: формат теперь GL_RGB, а не GL_RGBA, и тип GL_UNSIGNED_BYTE
    glTexImage2D(GL_TEXTURE_2D, 0, GL_RGB, 2, 2, 0, GL_RGB, GL_UNSIGNED_BYTE, data);

    // Отвязываем текстуру
    glBindTexture(GL_TEXTURE_2D, 0);
}

// Остальной код остается без изменений
Texture::~Texture() { glDeleteTextures(1, &m_RendererID); }
void Texture::bind(unsigned int slot) const {
    glActiveTexture(GL_TEXTURE0 + slot);
    glBindTexture(GL_TEXTURE_2D, m_RendererID);
}
void Texture::unbind() const { glBindTexture(GL_TEXTURE_2D, 0); }