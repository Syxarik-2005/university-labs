#pragma once
#include <string>

// Класс GLTexture - обертка для работы с текстурами OpenGL
// Инкапсулирует загрузку, создание и управление 2D-текстурами
class GLTexture
{
public:
    // Конструктор: загружает текстуру из файла
    // path - путь к файлу изображения (PNG, JPG, BMP и т.д.)
    GLTexture(const std::string& path);

    // Деструктор: освобождает ресурсы текстуры OpenGL
    ~GLTexture();

    // Привязка текстуры к указанному текстурному слоту
    // slot - номер текстурного слота (0-15, обычно)
    void bind(unsigned int slot = 0) const;

    // Отвязка текстуры (привязка нулевой текстуры)
    void unbind() const;

    // Геттеры для доступа к свойствам текстуры
    unsigned int getID() const { return m_textureID; }  // ID текстуры OpenGL
    int getWidth() const { return m_width; }           // Ширина текстуры в пикселях
    int getHeight() const { return m_height; }         // Высота текстуры в пикселях

private:
    unsigned int m_textureID;    // Идентификатор текстуры OpenGL
    int m_width;                // Ширина загруженного изображения
    int m_height;               // Высота загруженного изображения
    int m_nrChannels;           // Количество цветовых каналов (3 - RGB, 4 - RGBA)
};