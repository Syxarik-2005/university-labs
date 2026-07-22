#include <glad/glad.h>
#include <GLFW/glfw3.h>
#include <iostream>
#include <glm/glm.hpp>
#include <glm/gtc/matrix_transform.hpp>
#include <glm/gtc/type_ptr.hpp>

// Код вершинного шейдера (мы просто вставили его в строку для простоты)
const char* vertexShaderSource = "#version 330 core\n"
"layout (location = 0) in vec3 aPos;\n"
"void main()\n"
"{\n"
"   gl_Position = vec4(aPos.x, aPos.y, aPos.z, 1.0);\n"
"}\0";

// Код фрагментного шейдера
const char* fragmentShaderSource = "#version 330 core\n"
"out vec4 FragColor;\n"
"void main()\n"
"{\n"
"   FragColor = vec4(1.0f, 0.5f, 0.2f, 1.0f);\n"
"}\n\0";


int main()
{
    // --- ИНИЦИАЛИЗАЦИЯ (осталась прежней) ---
    glfwInit();
    glfwWindowHint(GLFW_CONTEXT_VERSION_MAJOR, 3);
    glfwWindowHint(GLFW_CONTEXT_VERSION_MINOR, 3);
    glfwWindowHint(GLFW_OPENGL_PROFILE, GLFW_OPENGL_CORE_PROFILE);

    GLFWwindow* window = glfwCreateWindow(800, 600, "My First Triangle!", NULL, NULL);
    if (window == NULL)
    {
        std::cout << "Failed to create GLFW window" << std::endl;
        glfwTerminate();
        return -1;
    }
    glfwMakeContextCurrent(window);

    if (!gladLoadGLLoader((GLADloadproc)glfwGetProcAddress))
    {
        std::cout << "Failed to initialize GLAD" << std::endl;
        return -1;
    }

    // --- СОЗДАНИЕ ШЕЙДЕРОВ ---
    // Вершинный шейдер
    unsigned int vertexShader = glCreateShader(GL_VERTEX_SHADER);
    glShaderSource(vertexShader, 1, &vertexShaderSource, NULL);
    glCompileShader(vertexShader);

    // Фрагментный шейдер
    unsigned int fragmentShader = glCreateShader(GL_FRAGMENT_SHADER);
    glShaderSource(fragmentShader, 1, &fragmentShaderSource, NULL);
    glCompileShader(fragmentShader);

    // Шейдерная программа (объединяем два шейдера в одну программу)
    unsigned int shaderProgram = glCreateProgram();
    glAttachShader(shaderProgram, vertexShader);
    glAttachShader(shaderProgram, fragmentShader);
    glLinkProgram(shaderProgram);

    // Удаляем шейдеры после линковки, они нам больше не нужны
    glDeleteShader(vertexShader);
    glDeleteShader(fragmentShader);


    // --- ПОДГОТОВКА ДАННЫХ ТРЕУГОЛЬНИКА ---
    float vertices[] = {
        -0.5f, -0.5f, 0.0f, // левый нижний угол
         0.5f, -0.5f, 0.0f, // правый нижний
         0.0f,  0.5f, 0.0f  // верхний центральный
    };

    unsigned int VBO, VAO;
    glGenVertexArrays(1, &VAO);
    glGenBuffers(1, &VBO);

    // 1. Привязываем VAO
    glBindVertexArray(VAO);

    // 2. Копируем наши вершины в буфер (VBO)
    glBindBuffer(GL_ARRAY_BUFFER, VBO);
    glBufferData(GL_ARRAY_BUFFER, sizeof(vertices), vertices, GL_STATIC_DRAW);

    // 3. Указываем OpenGL, как интерпретировать наши данные
    glVertexAttribPointer(0, 3, GL_FLOAT, GL_FALSE, 3 * sizeof(float), (void*)0);
    glEnableVertexAttribArray(0);

    // Отвязываем VBO и VAO
    glBindBuffer(GL_ARRAY_BUFFER, 0);
    glBindVertexArray(0);

    // --- Создаем матрицы ---
// Матрица проекции (наш "объектив")
    glm::mat4 projection = glm::perspective(glm::radians(45.0f), 800.0f / 600.0f, 0.1f, 100.0f);

    // --- ГЛАВНЫЙ ЦИКЛ ПРОГРАММЫ ---
    while (!glfwWindowShouldClose(window))
    {
        if (glfwGetKey(window, GLFW_KEY_ESCAPE) == GLFW_PRESS)
            glfwSetWindowShouldClose(window, true);

        // --- РЕНДЕРИНГ ---
        glClearColor(0.1f, 0.1f, 0.1f, 1.0f); // темно-серый фон
        glClear(GL_COLOR_BUFFER_BIT);

        // Рисуем наш треугольник
        glUseProgram(shaderProgram);      // Используем нашу шейдерную программу
        glBindVertexArray(VAO);           // Выбираем наш VAO с настройками
        glDrawArrays(GL_TRIANGLES, 0, 3); // Рисуем!

        // --- ОБМЕН БУФЕРАМИ И ОБРАБОТКА СОБЫТИЙ ---
        glfwSwapBuffers(window);
        glfwPollEvents();
    }

    // --- ОЧИСТКА РЕСУРСОВ ---
    glDeleteVertexArrays(1, &VAO);
    glDeleteBuffers(1, &VBO);
    glDeleteProgram(shaderProgram);

    glfwTerminate();
    return 0;
}