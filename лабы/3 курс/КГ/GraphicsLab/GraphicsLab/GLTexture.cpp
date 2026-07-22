#include "GLTexture.h"
#include <iostream>
#include <glad/glad.h>

#define STB_IMAGE_IMPLEMENTATION
#include "stb_image.h"

// Конструктор: загружает текстуру из файла и создает OpenGL текстуру
GLTexture::GLTexture(const std::string& path)
    : m_textureID(0), m_width(0), m_height(0), m_nrChannels(0)
{
    // Генерация текстуры OpenGL
    glGenTextures(1, &m_textureID);
    // Привязка текстуры для последующих операций
    glBindTexture(GL_TEXTURE_2D, m_textureID);

    // Настройка stb_image: переворачиваем изображение по вертикали
    // Это необходимо потому что OpenGL ожидает координаты (0,0) в левом нижнем углу,
    // а большинство форматов изображений хранят (0,0) в левом верхнем углу
    stbi_set_flip_vertically_on_load(true);

    // Загрузка изображения из файла
    // stbi_load возвращает указатель на данные пикселей
    unsigned char* data = stbi_load(path.c_str(), &m_width, &m_height, &m_nrChannels, 0);

    if (data) {
        // Определение формата текстуры на основе количества каналов
        GLenum format = GL_RGB;
        if (m_nrChannels == 1) format = GL_RED;      // Градации серого
        else if (m_nrChannels == 3) format = GL_RGB; // Цветное (RGB)
        else if (m_nrChannels == 4) format = GL_RGBA; // Цветное с прозрачностью (RGBA)

        // Загрузка данных изображения в текстуру OpenGL
        // GL_TEXTURE_2D - тип текстуры (2D текстура)
        // 0 - уровень mipmap (0 - основной уровень)
        // format - внутренний формат хранения в OpenGL
        // m_width, m_height - размеры текстуры
        // 0 - граница (должна быть 0)
        // format - формат входных данных
        // GL_UNSIGNED_BYTE - тип данных пикселей (0-255)
        // data - указатель на данные изображения
        glTexImage2D(GL_TEXTURE_2D, 0, format, m_width, m_height, 0, format, GL_UNSIGNED_BYTE, data);

        // Генерация mipmap'ов - уменьшенных копий текстуры для разных уровней детализации
        glGenerateMipmap(GL_TEXTURE_2D);

        // Настройка параметров текстуры:

        // Настройка поведения текстуры при выходе за границы текстурных координат
        // GL_TEXTURE_WRAP_S - поведение по горизонтали (U координата)
        // GL_TEXTURE_WRAP_T - поведение по вертикали (V координата)
        // GL_REPEAT - текстура повторяется
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_REPEAT);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_REPEAT);

        // Настройка фильтрации текстуры:

        // GL_TEXTURE_MIN_FILTER - фильтрация при уменьшении текстуры
        // GL_LINEAR_MIPMAP_LINEAR - трилинейная фильтрация (качественная)
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_LINEAR_MIPMAP_LINEAR);

        // GL_TEXTURE_MAG_FILTER - фильтрация при увеличении текстуры
        // GL_LINEAR - билинейная фильтрация
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_LINEAR);

        std::cout << "Текстура загружена: " << path << " (" << m_width << "x" << m_height << ", каналов: " << m_nrChannels << ")" << std::endl;
    }
    else {
        std::cout << "Ошибка загрузки текстуры: " << path << std::endl;
    }

    // Освобождение памяти, занятой данными изображения
    // Данные уже скопированы в видеопамять OpenGL
    stbi_image_free(data);
}

// Деструктор: освобождает ресурсы текстуры OpenGL
GLTexture::~GLTexture()
{
    glDeleteTextures(1, &m_textureID);
}

// Привязка текстуры к указанному текстурному слоту
void GLTexture::bind(unsigned int slot) const
{
    // Активация текстурного слота (GL_TEXTURE0, GL_TEXTURE1, и т.д.)
    glActiveTexture(GL_TEXTURE0 + slot);
    // Привязка текстуры к активному слоту
    glBindTexture(GL_TEXTURE_2D, m_textureID);
}

// Отвязка текстуры
void GLTexture::unbind() const
{
    glBindTexture(GL_TEXTURE_2D, 0);
}