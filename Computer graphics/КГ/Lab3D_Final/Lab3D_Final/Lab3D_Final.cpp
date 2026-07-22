
/*
#include <iostream>
#include <vector>
#include <string>
#include <cmath> // Для sin/cos
#include <glad/glad.h>
#include <GLFW/glfw3.h>
#include "GLFWWindowImpl.h"
#include "Shader.h"
#include "Camera3D.h"
#include "Transform.h"
#include "Texture.h"
#include "Event.h"
#include "KeyEvent.h"
#include "MouseEvent.h"


// Структура объекта
struct SceneObject {
    Transform transform;
    unsigned int VAO;
    unsigned int vertexCount;
    bool isCrystal; // Флаг: это кристалл или нет?      
};

class Application
{
public:
    Application() {
        m_Window = new GLFWWindowImpl(800, 600, "Mystic Crystal & Disco Party"); // Поменяли заголовок
        m_Window->SetEventCallback([this](Event& e) { OnEvent(e); });

        m_Shader = new Shader("shaders/lighting.vert", "shaders/lighting.frag");

        // Камеру поставим чуть повыше и подальше
        m_Camera = new Camera3D(glm::vec3(0.0f, 2.0f, 7.0f));
        m_Camera->Pitch = -20.0f; // Смотрим немного вниз

        initScene();
    }

    ~Application() {
        glDeleteVertexArrays(1, &m_CubeVAO);
        glDeleteVertexArrays(1, &m_DiamondVAO);
        delete m_Window; delete m_Shader; delete m_Camera; delete m_BrickTexture;
    }

    void Run() {
        while (m_Window->IsRunning()) {
            float currentFrame = (float)glfwGetTime();
            deltaTime = currentFrame - lastFrame;
            lastFrame = currentFrame;

            processInput();

            // --- ЛОГИКА ДИСКО-РЕЖИМА ---
            glm::vec3 lightColor = glm::vec3(1.0f); // Обычный белый свет
            float clearR = 0.1f, clearG = 0.1f, clearB = 0.1f; // Обычный серый фон

            if (isDiscoMode) {
                // Если диско включено, цвет света меняется по времени (радуга)
                lightColor.x = sin(currentFrame * 2.0f) * 0.5f + 0.5f;
                lightColor.y = sin(currentFrame * 0.7f) * 0.5f + 0.5f;
                lightColor.z = sin(currentFrame * 1.3f) * 0.5f + 0.5f;

                // Фон тоже слегка мигает
                clearR = lightColor.x * 0.2f;
                clearG = lightColor.y * 0.2f;
                clearB = lightColor.z * 0.2f;
            }

            glClearColor(clearR, clearG, clearB, 1.0f);
            glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT);

            m_Shader->use();
            m_Shader->setInt("u_Texture", 0);
            m_Shader->setVec3("lightColor", lightColor);

            // Источник света летает по кругу над сценой
            float lightX = sin(currentFrame) * 3.0f;
            float lightZ = cos(currentFrame) * 3.0f;
            m_Shader->setVec3("lightPos", glm::vec3(lightX, 2.0f, lightZ));

            m_Shader->setVec3("viewPos", m_Camera->Position);

            glm::mat4 projection = glm::perspective(glm::radians(45.0f), 800.0f / 600.0f, 0.1f, 100.0f);
            glm::mat4 view = m_Camera->GetViewMatrix();
            m_Shader->setMat4("projection", projection);
            m_Shader->setMat4("view", view);

            m_BrickTexture->bind(0);

            for (size_t i = 0; i < m_SceneObjects.size(); ++i) {

                // Скорость вращения: обычная или бешеная (если Диско)
                float rotSpeed = isDiscoMode ? 150.0f : 15.0f;

                // Вращаем объекты
                m_SceneObjects[i].transform.Rotation.y += rotSpeed * deltaTime * (i % 2 == 0 ? 1 : -1);

                // Если это КРИСТАЛЛ - он должен пульсировать (менять размер)
                if (m_SceneObjects[i].isCrystal) {
                    float pulse = sin(currentFrame * 3.0f) * 0.2f + 1.2f; // scale от 1.0 до 1.4
                    // Если мы сейчас не меняем его размер вручную, то применяем пульсацию
                    if (selectedObject != CONTROL_OBJECT || m_SelectedObjectIndex != i) {
                        m_SceneObjects[i].transform.Scale = glm::vec3(pulse);
                    }
                    // Кристалл еще и крутится по всем осям
                    m_SceneObjects[i].transform.Rotation.x += rotSpeed * deltaTime;
                    m_SceneObjects[i].transform.Rotation.z += rotSpeed * deltaTime;
                }

                m_Shader->setMat4("model", m_SceneObjects[i].transform.getModelMatrix());
                glBindVertexArray(m_SceneObjects[i].VAO);
                glDrawArrays(GL_TRIANGLES, 0, m_SceneObjects[i].vertexCount);
            }

            m_Window->OnUpdate();
        }
    }

    void OnEvent(Event& e) {
        if (e.GetEventType() == EventType::KeyPressed) {
            KeyPressedEvent& event = static_cast<KeyPressedEvent&>(e);
            int keyCode = event.GetKeyCode();

            // Переключение управления
            if (keyCode == GLFW_KEY_TAB) {
                selectedObject = (selectedObject == CONTROL_CAMERA) ? CONTROL_OBJECT : CONTROL_CAMERA;
                std::cout << "Mode: " << (selectedObject == CONTROL_CAMERA ? "CAMERA" : "OBJECT") << std::endl;
            }
            // Выбор объекта (1-5)
            if (keyCode >= GLFW_KEY_1 && keyCode <= GLFW_KEY_5) {
                m_SelectedObjectIndex = keyCode - GLFW_KEY_1;
                if (m_SelectedObjectIndex < m_SceneObjects.size())
                    std::cout << "Selected Object: " << m_SelectedObjectIndex + 1 << std::endl;
            }

            // --- ПРИКОЛ: ВКЛЮЧЕНИЕ ДИСКО ---
            if (keyCode == GLFW_KEY_F) {
                isDiscoMode = !isDiscoMode;
                std::cout << (isDiscoMode ? "--- DISCO MODE ON! ---" : "--- Disco mode off ---") << std::endl;
            }
        }
        else if (e.GetEventType() == EventType::MouseMoved) {
            MouseMovedEvent& event = static_cast<MouseMovedEvent&>(e);
            if (firstMouse) { lastX = event.GetX(); lastY = event.GetY(); firstMouse = false; }
            float xoffset = event.GetX() - lastX;
            float yoffset = lastY - event.GetY();
            lastX = event.GetX(); lastY = event.GetY();
            m_Camera->ProcessMouseMovement(xoffset, yoffset);
        }
    }

private:
    void processInput() {
        GLFWwindow* nativeWindow = m_Window->GetNativeWindow();
        if (glfwGetKey(nativeWindow, GLFW_KEY_ESCAPE) == GLFW_PRESS)
            glfwSetWindowShouldClose(nativeWindow, true);

        if (selectedObject == CONTROL_CAMERA) {
            if (glfwGetKey(nativeWindow, GLFW_KEY_W) == GLFW_PRESS) m_Camera->ProcessKeyboard(FORWARD, deltaTime);
            if (glfwGetKey(nativeWindow, GLFW_KEY_S) == GLFW_PRESS) m_Camera->ProcessKeyboard(BACKWARD, deltaTime);
            if (glfwGetKey(nativeWindow, GLFW_KEY_A) == GLFW_PRESS) m_Camera->ProcessKeyboard(LEFT, deltaTime);
            if (glfwGetKey(nativeWindow, GLFW_KEY_D) == GLFW_PRESS) m_Camera->ProcessKeyboard(RIGHT, deltaTime);
        }
        else {
            if (m_SelectedObjectIndex < m_SceneObjects.size()) {
                Transform& t = m_SceneObjects[m_SelectedObjectIndex].transform;
                float speed = 2.5f * deltaTime;
                float rotSpeed = 50.0f * deltaTime;
                float scaleSpeed = 1.0f * deltaTime;

                if (glfwGetKey(nativeWindow, GLFW_KEY_W) == GLFW_PRESS) t.Position.z -= speed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_S) == GLFW_PRESS) t.Position.z += speed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_A) == GLFW_PRESS) t.Position.x -= speed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_D) == GLFW_PRESS) t.Position.x += speed;

                if (glfwGetKey(nativeWindow, GLFW_KEY_E) == GLFW_PRESS) t.Rotation.y += rotSpeed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_Q) == GLFW_PRESS) t.Rotation.y -= rotSpeed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_R) == GLFW_PRESS) t.Rotation.x += rotSpeed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_F) == GLFW_PRESS) t.Rotation.x -= rotSpeed;

                if (glfwGetKey(nativeWindow, GLFW_KEY_EQUAL) == GLFW_PRESS) t.Scale += glm::vec3(scaleSpeed);
                if (glfwGetKey(nativeWindow, GLFW_KEY_MINUS) == GLFW_PRESS) t.Scale -= glm::vec3(scaleSpeed);
            }
        }
    }

    void initScene() {
        glEnable(GL_DEPTH_TEST);

        // --- ГЕОМЕТРИЯ КУБА ---
        float cubeVertices[] = { -0.5f,-0.5f,-0.5f,0.0f,0.0f,-1.0f,0.0f,0.0f,0.5f,-0.5f,-0.5f,0.0f,0.0f,-1.0f,1.0f,0.0f,0.5f,0.5f,-0.5f,0.0f,0.0f,-1.0f,1.0f,1.0f,0.5f,0.5f,-0.5f,0.0f,0.0f,-1.0f,1.0f,1.0f,-0.5f,0.5f,-0.5f,0.0f,0.0f,-1.0f,0.0f,1.0f,-0.5f,-0.5f,-0.5f,0.0f,0.0f,-1.0f,0.0f,0.0f,-0.5f,-0.5f,0.5f,0.0f,0.0f,1.0f,0.0f,0.0f,0.5f,-0.5f,0.5f,0.0f,0.0f,1.0f,1.0f,0.0f,0.5f,0.5f,0.5f,0.0f,0.0f,1.0f,1.0f,1.0f,0.5f,0.5f,0.5f,0.0f,0.0f,1.0f,1.0f,1.0f,-0.5f,0.5f,0.5f,0.0f,0.0f,1.0f,0.0f,1.0f,-0.5f,-0.5f,0.5f,0.0f,0.0f,1.0f,0.0f,0.0f,-0.5f,0.5f,0.5f,-1.0f,0.0f,0.0f,1.0f,0.0f,-0.5f,0.5f,-0.5f,-1.0f,0.0f,0.0f,1.0f,1.0f,-0.5f,-0.5f,-0.5f,-1.0f,0.0f,0.0f,0.0f,1.0f,-0.5f,-0.5f,-0.5f,-1.0f,0.0f,0.0f,0.0f,1.0f,-0.5f,-0.5f,0.5f,-1.0f,0.0f,0.0f,0.0f,0.0f,-0.5f,0.5f,0.5f,-1.0f,0.0f,0.0f,1.0f,0.0f,0.5f,0.5f,0.5f,1.0f,0.0f,0.0f,1.0f,0.0f,0.5f,0.5f,-0.5f,1.0f,0.0f,0.0f,1.0f,1.0f,0.5f,-0.5f,-0.5f,1.0f,0.0f,0.0f,0.0f,1.0f,0.5f,-0.5f,-0.5f,1.0f,0.0f,0.0f,0.0f,1.0f,0.5f,-0.5f,0.5f,1.0f,0.0f,0.0f,0.0f,0.0f,0.5f,0.5f,0.5f,1.0f,0.0f,0.0f,1.0f,0.0f,-0.5f,-0.5f,-0.5f,0.0f,-1.0f,0.0f,0.0f,1.0f,0.5f,-0.5f,-0.5f,0.0f,-1.0f,0.0f,1.0f,1.0f,0.5f,-0.5f,0.5f,0.0f,-1.0f,0.0f,1.0f,0.0f,0.5f,-0.5f,0.5f,0.0f,-1.0f,0.0f,1.0f,0.0f,-0.5f,-0.5f,0.5f,0.0f,-1.0f,0.0f,0.0f,0.0f,-0.5f,-0.5f,-0.5f,0.0f,-1.0f,0.0f,0.0f,1.0f,-0.5f,0.5f,-0.5f,0.0f,1.0f,0.0f,0.0f,1.0f,0.5f,0.5f,-0.5f,0.0f,1.0f,0.0f,1.0f,1.0f,0.5f,0.5f,0.5f,0.0f,1.0f,0.0f,1.0f,0.0f,0.5f,0.5f,0.5f,0.0f,1.0f,0.0f,1.0f,0.0f,-0.5f,0.5f,0.5f,0.0f,1.0f,0.0f,0.0f,0.0f,-0.5f,0.5f,-0.5f,0.0f,1.0f,0.0f,0.0f,1.0f };
        unsigned int cubeVBO;
        glGenVertexArrays(1, &m_CubeVAO); glGenBuffers(1, &cubeVBO);
        glBindVertexArray(m_CubeVAO); glBindBuffer(GL_ARRAY_BUFFER, cubeVBO);
        glBufferData(GL_ARRAY_BUFFER, sizeof(cubeVertices), cubeVertices, GL_STATIC_DRAW);
        glVertexAttribPointer(0, 3, GL_FLOAT, GL_FALSE, 8 * sizeof(float), (void*)0); glEnableVertexAttribArray(0);
        glVertexAttribPointer(1, 3, GL_FLOAT, GL_FALSE, 8 * sizeof(float), (void*)(3 * sizeof(float))); glEnableVertexAttribArray(1);
        glVertexAttribPointer(2, 2, GL_FLOAT, GL_FALSE, 8 * sizeof(float), (void*)(6 * sizeof(float))); glEnableVertexAttribArray(2);

        // --- ГЕОМЕТРИЯ ОКТАЭДРА (КРИСТАЛЛ/АЛМАЗ) ---
        // Это две пирамиды, склеенные основаниями
        float diamondVertices[] = {
            // ВЕРХНЯЯ ПИРАМИДА
            // Передняя грань
            -0.5f, 0.0f,  0.5f,  0.0f, 0.7f, 0.7f,  0.0f, 0.0f,
             0.5f, 0.0f,  0.5f,  0.0f, 0.7f, 0.7f,  1.0f, 0.0f,
             0.0f, 0.8f,  0.0f,  0.0f, 0.7f, 0.7f,  0.5f, 1.0f,
             // Правая грань
              0.5f, 0.0f,  0.5f,  0.7f, 0.7f, 0.0f,  0.0f, 0.0f,
              0.5f, 0.0f, -0.5f,  0.7f, 0.7f, 0.0f,  1.0f, 0.0f,
              0.0f, 0.8f,  0.0f,  0.7f, 0.7f, 0.0f,  0.5f, 1.0f,
              // Задняя грань
               0.5f, 0.0f, -0.5f,  0.0f, 0.7f,-0.7f,  0.0f, 0.0f,
              -0.5f, 0.0f, -0.5f,  0.0f, 0.7f,-0.7f,  1.0f, 0.0f,
               0.0f, 0.8f,  0.0f,  0.0f, 0.7f,-0.7f,  0.5f, 1.0f,
               // Левая грань
               -0.5f, 0.0f, -0.5f, -0.7f, 0.7f, 0.0f,  0.0f, 0.0f,
               -0.5f, 0.0f,  0.5f, -0.7f, 0.7f, 0.0f,  1.0f, 0.0f,
                0.0f, 0.8f,  0.0f, -0.7f, 0.7f, 0.0f,  0.5f, 1.0f,

                // НИЖНЯЯ ПИРАМИДА
                // Передняя грань
                -0.5f, 0.0f,  0.5f,  0.0f,-0.7f, 0.7f,  0.0f, 0.0f,
                 0.5f, 0.0f,  0.5f,  0.0f,-0.7f, 0.7f,  1.0f, 0.0f,
                 0.0f,-0.8f,  0.0f,  0.0f,-0.7f, 0.7f,  0.5f, 1.0f,
                 // Правая грань
                  0.5f, 0.0f,  0.5f,  0.7f,-0.7f, 0.0f,  0.0f, 0.0f,
                  0.5f, 0.0f, -0.5f,  0.7f,-0.7f, 0.0f,  1.0f, 0.0f,
                  0.0f,-0.8f,  0.0f,  0.7f,-0.7f, 0.0f,  0.5f, 1.0f,
                  // Задняя грань
                   0.5f, 0.0f, -0.5f,  0.0f,-0.7f,-0.7f,  0.0f, 0.0f,
                  -0.5f, 0.0f, -0.5f,  0.0f,-0.7f,-0.7f,  1.0f, 0.0f,
                   0.0f,-0.8f,  0.0f,  0.0f,-0.7f,-0.7f,  0.5f, 1.0f,
                   // Левая грань
                   -0.5f, 0.0f, -0.5f, -0.7f,-0.7f, 0.0f,  0.0f, 0.0f,
                   -0.5f, 0.0f,  0.5f, -0.7f,-0.7f, 0.0f,  1.0f, 0.0f,
                    0.0f,-0.8f,  0.0f, -0.7f,-0.7f, 0.0f,  0.5f, 1.0f,
        };
        unsigned int diamondVBO;
        glGenVertexArrays(1, &m_DiamondVAO); glGenBuffers(1, &diamondVBO);
        glBindVertexArray(m_DiamondVAO); glBindBuffer(GL_ARRAY_BUFFER, diamondVBO);
        glBufferData(GL_ARRAY_BUFFER, sizeof(diamondVertices), diamondVertices, GL_STATIC_DRAW);
        glVertexAttribPointer(0, 3, GL_FLOAT, GL_FALSE, 8 * sizeof(float), (void*)0); glEnableVertexAttribArray(0);
        glVertexAttribPointer(1, 3, GL_FLOAT, GL_FALSE, 8 * sizeof(float), (void*)(3 * sizeof(float))); glEnableVertexAttribArray(1);
        glVertexAttribPointer(2, 2, GL_FLOAT, GL_FALSE, 8 * sizeof(float), (void*)(6 * sizeof(float))); glEnableVertexAttribArray(2);

        // --- СОБИРАЕМ СЦЕНУ ---

        // 1. Центральный кристалл (выбирается клавишей '1')
        // isCrystal = true
        m_SceneObjects.push_back({ Transform(glm::vec3(0.0f, 0.0f, 0.0f)), m_DiamondVAO, 24, true });

        // 2-5. Кубы, летающие вокруг (Стоунхендж)
        // isCrystal = false
        m_SceneObjects.push_back({ Transform(glm::vec3(2.5f, 0.0f,  0.0f)), m_CubeVAO, 36, false });
        m_SceneObjects.push_back({ Transform(glm::vec3(-2.5f, 0.0f,  0.0f)), m_CubeVAO, 36, false });
        m_SceneObjects.push_back({ Transform(glm::vec3(0.0f, 0.0f,  2.5f)), m_CubeVAO, 36, false });
        m_SceneObjects.push_back({ Transform(glm::vec3(0.0f, 0.0f, -2.5f)), m_CubeVAO, 36, false });

        m_BrickTexture = new Texture("textures/bricks1.jpg");
    }
private:
    GLFWWindowImpl* m_Window; Shader* m_Shader; Camera3D* m_Camera; Texture* m_BrickTexture;
    unsigned int m_CubeVAO, m_DiamondVAO;
    std::vector<SceneObject> m_SceneObjects;
    enum ControllableObject { CONTROL_CAMERA, CONTROL_OBJECT };
    ControllableObject selectedObject = CONTROL_CAMERA;
    int m_SelectedObjectIndex = 0;
    bool isDiscoMode = false; // Флаг для прикола
    float deltaTime = 0.0f, lastFrame = 0.0f;
    float lastX = 400, lastY = 300;
    bool firstMouse = true;
};

int main() { Application app; app.Run(); return 0; }



*/

































































































#include <iostream>
#include <vector>
#include <string>
#include <glad/glad.h>
#include <GLFW/glfw3.h>
#include "GLFWWindowImpl.h"
#include "Shader.h"
#include "Camera3D.h"
#include "Transform.h"
#include "Texture.h"
#include "Event.h"
#include "KeyEvent.h"
#include "MouseEvent.h"


struct SceneObject {
    Transform transform;
    unsigned int VAO;
    unsigned int vertexCount;
};

class Application {
public:
    Application() {
        m_Window = new GLFWWindowImpl(800, 600, "Final Lab - Manual Matrix & Stretching");
        m_Window->SetEventCallback([this](Event& e) { OnEvent(e); });
        m_Shader = new Shader("shaders/lighting.vert", "shaders/lighting.frag");
        m_Camera = new Camera3D(glm::vec3(0.0f, 0.0f, 5.0f));
        initScene();
    }
    ~Application() {
        glDeleteVertexArrays(1, &m_CubeVAO);
        glDeleteVertexArrays(1, &m_PyramidVAO);
        delete m_Window; delete m_Shader; delete m_Camera; delete m_BrickTexture;
    }

    void Run() {
        while (m_Window->IsRunning()) {
            float currentFrame = (float)glfwGetTime();
            deltaTime = currentFrame - lastFrame;
            lastFrame = currentFrame;

            processInput();

            glClearColor(0.1f, 0.1f, 0.1f, 1.0f);
            glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT);

            m_Shader->use();
            m_Shader->setInt("u_Texture", 0);
            m_Shader->setVec3("lightColor", glm::vec3(1.0f));
            m_Shader->setVec3("lightPos", glm::vec3(1.2f, 1.0f, 2.0f));
            m_Shader->setVec3("viewPos", m_Camera->Position);

            glm::mat4 projection = glm::perspective(glm::radians(45.0f), 800.0f / 600.0f, 0.1f, 100.0f);
            glm::mat4 view = m_Camera->GetViewMatrix();
            m_Shader->setMat4("projection", projection);
            m_Shader->setMat4("view", view);

            m_BrickTexture->bind(0);

            for (size_t i = 0; i < m_SceneObjects.size(); ++i) {
                // Вращение для демонстрации
                m_SceneObjects[i].transform.Rotation.y += 15.0f * deltaTime * (i + 1);

                m_Shader->setMat4("model", m_SceneObjects[i].transform.getModelMatrix());
                glBindVertexArray(m_SceneObjects[i].VAO);
                glDrawArrays(GL_TRIANGLES, 0, m_SceneObjects[i].vertexCount);
            }
            m_Window->OnUpdate();
        }
    }

    void OnEvent(Event& e) {
        if (e.GetEventType() == EventType::KeyPressed) {
            KeyPressedEvent& event = static_cast<KeyPressedEvent&>(e);
            int keyCode = event.GetKeyCode();
            if (keyCode == GLFW_KEY_TAB) {
                selectedObject = (selectedObject == CONTROL_CAMERA) ? CONTROL_OBJECT : CONTROL_CAMERA;
                std::cout << "Control: " << (selectedObject == CONTROL_CAMERA ? "CAMERA" : "OBJECT") << std::endl;
            }
            if (keyCode >= GLFW_KEY_1 && keyCode <= GLFW_KEY_4) {
                m_SelectedObjectIndex = keyCode - GLFW_KEY_1;
                std::cout << "Selected Object: " << m_SelectedObjectIndex + 1 << std::endl;
            }
        }
        else if (e.GetEventType() == EventType::MouseMoved) {
            MouseMovedEvent& event = static_cast<MouseMovedEvent&>(e);
            if (firstMouse) { lastX = event.GetX(); lastY = event.GetY(); firstMouse = false; }
            float xoffset = event.GetX() - lastX;
            float yoffset = lastY - event.GetY();
            lastX = event.GetX(); lastY = event.GetY();
            m_Camera->ProcessMouseMovement(xoffset, yoffset);
        }
    }

private:
    void processInput() {
        GLFWwindow* nativeWindow = m_Window->GetNativeWindow();
        if (glfwGetKey(nativeWindow, GLFW_KEY_ESCAPE) == GLFW_PRESS)
            glfwSetWindowShouldClose(nativeWindow, true);

        if (selectedObject == CONTROL_CAMERA) {
            if (glfwGetKey(nativeWindow, GLFW_KEY_W) == GLFW_PRESS) m_Camera->ProcessKeyboard(FORWARD, deltaTime);
            if (glfwGetKey(nativeWindow, GLFW_KEY_S) == GLFW_PRESS) m_Camera->ProcessKeyboard(BACKWARD, deltaTime);
            if (glfwGetKey(nativeWindow, GLFW_KEY_A) == GLFW_PRESS) m_Camera->ProcessKeyboard(LEFT, deltaTime);
            if (glfwGetKey(nativeWindow, GLFW_KEY_D) == GLFW_PRESS) m_Camera->ProcessKeyboard(RIGHT, deltaTime);
        }
        else {
            if (m_SelectedObjectIndex < m_SceneObjects.size()) {
                Transform& selectedTransform = m_SceneObjects[m_SelectedObjectIndex].transform;
                float speed = 2.5f * deltaTime;
                float rotSpeed = 50.0f * deltaTime;
                float scaleSpeed = 1.0f * deltaTime;

                // Перемещение (WADS)
                if (glfwGetKey(nativeWindow, GLFW_KEY_W) == GLFW_PRESS) selectedTransform.Position.z -= speed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_S) == GLFW_PRESS) selectedTransform.Position.z += speed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_A) == GLFW_PRESS) selectedTransform.Position.x -= speed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_D) == GLFW_PRESS) selectedTransform.Position.x += speed;

                // Вращение (Q, E, R, F, Z, X)
                if (glfwGetKey(nativeWindow, GLFW_KEY_E) == GLFW_PRESS) selectedTransform.Rotation.y += rotSpeed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_Q) == GLFW_PRESS) selectedTransform.Rotation.y -= rotSpeed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_R) == GLFW_PRESS) selectedTransform.Rotation.x += rotSpeed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_F) == GLFW_PRESS) selectedTransform.Rotation.x -= rotSpeed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_Z) == GLFW_PRESS) selectedTransform.Rotation.z += rotSpeed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_X) == GLFW_PRESS) selectedTransform.Rotation.z -= rotSpeed;

                // Равномерное масштабирование (+/-)
                if (glfwGetKey(nativeWindow, GLFW_KEY_EQUAL) == GLFW_PRESS) selectedTransform.Scale += glm::vec3(scaleSpeed);
                if (glfwGetKey(nativeWindow, GLFW_KEY_MINUS) == GLFW_PRESS) selectedTransform.Scale -= glm::vec3(scaleSpeed);

                // --- РАСТЯГИВАНИЕ (НЕРАВНОМЕРНОЕ) ---
                // Стрелки Влево/Вправо растягивают по X
                if (glfwGetKey(nativeWindow, GLFW_KEY_RIGHT) == GLFW_PRESS) selectedTransform.Scale.x += scaleSpeed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_LEFT) == GLFW_PRESS) selectedTransform.Scale.x -= scaleSpeed;
                // Стрелки Вверх/Вниз растягивают по Y
                if (glfwGetKey(nativeWindow, GLFW_KEY_UP) == GLFW_PRESS) selectedTransform.Scale.y += scaleSpeed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_DOWN) == GLFW_PRESS) selectedTransform.Scale.y -= scaleSpeed;
            }
        }
    }

    void initScene() {
        glEnable(GL_DEPTH_TEST);

        float cubeVertices[] = { -0.5f,-0.5f,-0.5f,0.0f,0.0f,-1.0f,0.0f,0.0f,0.5f,-0.5f,-0.5f,0.0f,0.0f,-1.0f,1.0f,0.0f,0.5f,0.5f,-0.5f,0.0f,0.0f,-1.0f,1.0f,1.0f,0.5f,0.5f,-0.5f,0.0f,0.0f,-1.0f,1.0f,1.0f,-0.5f,0.5f,-0.5f,0.0f,0.0f,-1.0f,0.0f,1.0f,-0.5f,-0.5f,-0.5f,0.0f,0.0f,-1.0f,0.0f,0.0f,-0.5f,-0.5f,0.5f,0.0f,0.0f,1.0f,0.0f,0.0f,0.5f,-0.5f,0.5f,0.0f,0.0f,1.0f,1.0f,0.0f,0.5f,0.5f,0.5f,0.0f,0.0f,1.0f,1.0f,1.0f,0.5f,0.5f,0.5f,0.0f,0.0f,1.0f,1.0f,1.0f,-0.5f,0.5f,0.5f,0.0f,0.0f,1.0f,0.0f,1.0f,-0.5f,-0.5f,0.5f,0.0f,0.0f,1.0f,0.0f,0.0f,-0.5f,0.5f,0.5f,-1.0f,0.0f,0.0f,1.0f,0.0f,-0.5f,0.5f,-0.5f,-1.0f,0.0f,0.0f,1.0f,1.0f,-0.5f,-0.5f,-0.5f,-1.0f,0.0f,0.0f,0.0f,1.0f,-0.5f,-0.5f,-0.5f,-1.0f,0.0f,0.0f,0.0f,1.0f,-0.5f,-0.5f,0.5f,-1.0f,0.0f,0.0f,0.0f,0.0f,-0.5f,0.5f,0.5f,-1.0f,0.0f,0.0f,1.0f,0.0f,0.5f,0.5f,0.5f,1.0f,0.0f,0.0f,1.0f,0.0f,0.5f,0.5f,-0.5f,1.0f,0.0f,0.0f,1.0f,1.0f,0.5f,-0.5f,-0.5f,1.0f,0.0f,0.0f,0.0f,1.0f,0.5f,-0.5f,-0.5f,1.0f,0.0f,0.0f,0.0f,1.0f,0.5f,-0.5f,0.5f,1.0f,0.0f,0.0f,0.0f,0.0f,0.5f,0.5f,0.5f,1.0f,0.0f,0.0f,1.0f,0.0f,-0.5f,-0.5f,-0.5f,0.0f,-1.0f,0.0f,0.0f,1.0f,0.5f,-0.5f,-0.5f,0.0f,-1.0f,0.0f,1.0f,1.0f,0.5f,-0.5f,0.5f,0.0f,-1.0f,0.0f,1.0f,0.0f,0.5f,-0.5f,0.5f,0.0f,-1.0f,0.0f,1.0f,0.0f,-0.5f,-0.5f,0.5f,0.0f,-1.0f,0.0f,0.0f,0.0f,-0.5f,-0.5f,-0.5f,0.0f,-1.0f,0.0f,0.0f,1.0f,-0.5f,0.5f,-0.5f,0.0f,1.0f,0.0f,1.0f,1.0f,0.5f,0.5f,0.5f,0.0f,1.0f,0.0f,1.0f,0.0f,0.5f,0.5f,0.5f,0.0f,1.0f,0.0f,1.0f,0.0f,-0.5f,0.5f,0.5f,0.0f,1.0f,0.0f,0.0f,0.0f,-0.5f,0.5f,-0.5f,0.0f,1.0f,0.0f,0.0f,1.0f };
        unsigned int cubeVBO; glGenVertexArrays(1, &m_CubeVAO); glGenBuffers(1, &cubeVBO); glBindVertexArray(m_CubeVAO); glBindBuffer(GL_ARRAY_BUFFER, cubeVBO); glBufferData(GL_ARRAY_BUFFER, sizeof(cubeVertices), cubeVertices, GL_STATIC_DRAW); glVertexAttribPointer(0, 3, GL_FLOAT, GL_FALSE, 8 * sizeof(float), (void*)0); glEnableVertexAttribArray(0); glVertexAttribPointer(1, 3, GL_FLOAT, GL_FALSE, 8 * sizeof(float), (void*)(3 * sizeof(float))); glEnableVertexAttribArray(1); glVertexAttribPointer(2, 2, GL_FLOAT, GL_FALSE, 8 * sizeof(float), (void*)(6 * sizeof(float))); glEnableVertexAttribArray(2);

        float pyramidVertices[] = { -0.5f,-0.5f,-0.5f,0.0f,-1.0f,0.0f,0.0f,0.0f,0.5f,-0.5f,-0.5f,0.0f,-1.0f,0.0f,1.0f,0.0f,0.5f,-0.5f,0.5f,0.0f,-1.0f,0.0f,1.0f,1.0f,0.5f,-0.5f,0.5f,0.0f,-1.0f,0.0f,1.0f,1.0f,-0.5f,-0.5f,0.5f,0.0f,-1.0f,0.0f,0.0f,1.0f,-0.5f,-0.5f,-0.5f,0.0f,-1.0f,0.0f,0.0f,0.0f,-0.5f,-0.5f,0.5f,0.0f,0.447f,0.894f,0.0f,0.0f,0.5f,-0.5f,0.5f,0.0f,0.447f,0.894f,1.0f,0.0f,0.0f,0.5f,0.0f,0.0f,0.447f,0.894f,0.5f,1.0f,0.5f,-0.5f,0.5f,0.894f,0.447f,0.0f,0.0f,0.0f,0.5f,-0.5f,-0.5f,0.894f,0.447f,0.0f,1.0f,0.0f,0.0f,0.5f,0.0f,0.894f,0.447f,0.0f,0.5f,1.0f,0.5f,-0.5f,-0.5f,0.0f,0.447f,-0.894f,0.0f,0.0f,-0.5f,-0.5f,-0.5f,0.0f,0.447f,-0.894f,1.0f,0.0f,0.0f,0.5f,0.0f,0.0f,0.447f,-0.894f,0.5f,1.0f,-0.5f,-0.5f,-0.5f,-0.894f,0.447f,0.0f,0.0f,0.0f,-0.5f,-0.5f,0.5f,-0.894f,0.447f,0.0f,1.0f,0.0f,0.0f,0.5f,0.0f,-0.894f,0.447f,0.0f,0.5f,1.0f };
        unsigned int pyramidVBO; glGenVertexArrays(1, &m_PyramidVAO); glGenBuffers(1, &pyramidVBO); glBindVertexArray(m_PyramidVAO); glBindBuffer(GL_ARRAY_BUFFER, pyramidVBO); glBufferData(GL_ARRAY_BUFFER, sizeof(pyramidVertices), pyramidVertices, GL_STATIC_DRAW); glVertexAttribPointer(0, 3, GL_FLOAT, GL_FALSE, 8 * sizeof(float), (void*)0); glEnableVertexAttribArray(0); glVertexAttribPointer(1, 3, GL_FLOAT, GL_FALSE, 8 * sizeof(float), (void*)(3 * sizeof(float))); glEnableVertexAttribArray(1); glVertexAttribPointer(2, 2, GL_FLOAT, GL_FALSE, 8 * sizeof(float), (void*)(6 * sizeof(float))); glEnableVertexAttribArray(2);

        m_SceneObjects.push_back({ Transform(glm::vec3(0.0f, 0.0f, 0.0f)), m_CubeVAO, 36 });
        m_SceneObjects.push_back({ Transform(glm::vec3(2.0f, 2.0f, -8.0f)), m_PyramidVAO, 18 });
        m_SceneObjects.push_back({ Transform(glm::vec3(-1.5f, -1.0f, -2.5f)), m_CubeVAO, 36 });
        m_SceneObjects.push_back({ Transform(glm::vec3(-1.3f, 1.0f, -1.5f), glm::vec3(0), glm::vec3(0.5f)), m_PyramidVAO, 18 });

        m_BrickTexture = new Texture("textures/bricks.jpg");
    }
private:
    GLFWWindowImpl* m_Window; Shader* m_Shader; Camera3D* m_Camera; Texture* m_BrickTexture;
    unsigned int m_CubeVAO, m_PyramidVAO;
    std::vector<SceneObject> m_SceneObjects;
    enum ControllableObject { CONTROL_CAMERA, CONTROL_OBJECT };
    ControllableObject selectedObject = CONTROL_CAMERA;
    int m_SelectedObjectIndex = 0;
    float deltaTime = 0.0f, lastFrame = 0.0f;
    float lastX = 400, lastY = 300;
    bool firstMouse = true;
};

int main() { Application app; app.Run(); return 0; }












































































































































/*
// ===================================================================
// Структура для описания объекта на сцене
// ===================================================================
struct SceneObject
{
    Transform transform;
    unsigned int VAO;
    unsigned int vertexCount;
};

// ===================================================================
// Главный класс-приложение.
// ===================================================================
class Application
{
public:
    Application() {
        m_Window = new GLFWWindowImpl(800, 600, "Full Scene Editor!");
        m_Window->SetEventCallback([this](Event& e) { OnEvent(e); });
        m_Shader = new Shader("shaders/lighting.vert", "shaders/lighting.frag");
        m_Camera = new Camera3D(glm::vec3(0.0f, 0.0f, 5.0f));
        initScene();
    }
    ~Application() {
        glDeleteVertexArrays(1, &m_CubeVAO);
        glDeleteVertexArrays(1, &m_PyramidVAO);
        delete m_Window;
        delete m_Shader;
        delete m_Camera;
        delete m_BrickTexture;
    }

    void Run() {
        while (m_Window->IsRunning()) {
            float currentFrame = (float)glfwGetTime();
            deltaTime = currentFrame - lastFrame;
            lastFrame = currentFrame;

            processInput();

            glClearColor(0.1f, 0.1f, 0.1f, 1.0f);
            glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT);

            m_Shader->use();
            m_Shader->setInt("u_Texture", 0);
            m_Shader->setVec3("lightColor", glm::vec3(1.0f));
            m_Shader->setVec3("lightPos", glm::vec3(1.2f, 1.0f, 2.0f));
            m_Shader->setVec3("viewPos", m_Camera->Position);

            glm::mat4 projection = glm::perspective(glm::radians(45.0f), 800.0f / 600.0f, 0.1f, 100.0f);
            glm::mat4 view = m_Camera->GetViewMatrix();
            m_Shader->setMat4("projection", projection);
            m_Shader->setMat4("view", view);

            m_BrickTexture->bind(0);

            for (size_t i = 0; i < m_SceneObjects.size(); ++i) {
                // Вращаем каждый объект для динамики
                m_SceneObjects[i].transform.Rotation.y += 10.0f * deltaTime * (i + 1);

                m_Shader->setMat4("model", m_SceneObjects[i].transform.getModelMatrix());
                glBindVertexArray(m_SceneObjects[i].VAO);
                glDrawArrays(GL_TRIANGLES, 0, m_SceneObjects[i].vertexCount);
            }

            m_Window->OnUpdate();
        }
    }

    void OnEvent(Event& e) {
        if (e.GetEventType() == EventType::KeyPressed) {
            KeyPressedEvent& event = static_cast<KeyPressedEvent&>(e);
            int keyCode = event.GetKeyCode();
            if (keyCode == GLFW_KEY_TAB) {
                selectedObject = (selectedObject == CONTROL_CAMERA) ? CONTROL_OBJECT : CONTROL_CAMERA;
                std::cout << "Control switched to: " << (selectedObject == CONTROL_CAMERA ? "CAMERA" : "OBJECT mode") << std::endl;
            }
            if (keyCode >= GLFW_KEY_1 && keyCode <= GLFW_KEY_4) {
                m_SelectedObjectIndex = keyCode - GLFW_KEY_1;
                std::cout << "Selected Object: " << m_SelectedObjectIndex + 1 << std::endl;
            }
        }
        else if (e.GetEventType() == EventType::MouseMoved) {
            MouseMovedEvent& event = static_cast<MouseMovedEvent&>(e);
            if (firstMouse) { lastX = event.GetX(); lastY = event.GetY(); firstMouse = false; }
            float xoffset = event.GetX() - lastX;
            float yoffset = lastY - event.GetY();
            lastX = event.GetX();
            lastY = event.GetY();
            m_Camera->ProcessMouseMovement(xoffset, yoffset);
        }
    }
private:
    void processInput() {
        GLFWwindow* nativeWindow = m_Window->GetNativeWindow();
        if (glfwGetKey(nativeWindow, GLFW_KEY_ESCAPE) == GLFW_PRESS)
            glfwSetWindowShouldClose(nativeWindow, true);

        if (selectedObject == CONTROL_CAMERA) {
            if (glfwGetKey(nativeWindow, GLFW_KEY_W) == GLFW_PRESS) m_Camera->ProcessKeyboard(FORWARD, deltaTime);
            if (glfwGetKey(nativeWindow, GLFW_KEY_S) == GLFW_PRESS) m_Camera->ProcessKeyboard(BACKWARD, deltaTime);
            if (glfwGetKey(nativeWindow, GLFW_KEY_A) == GLFW_PRESS) m_Camera->ProcessKeyboard(LEFT, deltaTime);
            if (glfwGetKey(nativeWindow, GLFW_KEY_D) == GLFW_PRESS) m_Camera->ProcessKeyboard(RIGHT, deltaTime);
        }
        else {
            if (m_SelectedObjectIndex < m_SceneObjects.size()) {
                Transform& selectedTransform = m_SceneObjects[m_SelectedObjectIndex].transform;
                float speed = 2.5f * deltaTime;
                float rotationSpeed = 50.0f * deltaTime;
                float scaleSpeed = 1.0f * deltaTime;

                // Перемещение
                if (glfwGetKey(nativeWindow, GLFW_KEY_W) == GLFW_PRESS) selectedTransform.Position.z -= speed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_S) == GLFW_PRESS) selectedTransform.Position.z += speed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_A) == GLFW_PRESS) selectedTransform.Position.x -= speed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_D) == GLFW_PRESS) selectedTransform.Position.x += speed;

                // Вращение
                if (glfwGetKey(nativeWindow, GLFW_KEY_E) == GLFW_PRESS) selectedTransform.Rotation.y += rotationSpeed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_Q) == GLFW_PRESS) selectedTransform.Rotation.y -= rotationSpeed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_R) == GLFW_PRESS) selectedTransform.Rotation.x += rotationSpeed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_F) == GLFW_PRESS) selectedTransform.Rotation.x -= rotationSpeed;

                // <--- НОВОЕ: МАСШТАБИРОВАНИЕ ---
                if (glfwGetKey(nativeWindow, GLFW_KEY_EQUAL) == GLFW_PRESS) // Клавиша '+' (на той же кнопке, что и '=')
                {
                    selectedTransform.Scale += glm::vec3(scaleSpeed);
                }
                if (glfwGetKey(nativeWindow, GLFW_KEY_MINUS) == GLFW_PRESS) // Клавиша '-'
                {
                    // Добавим проверку, чтобы объект не стал невидимым или вывернутым
                    if (selectedTransform.Scale.x > scaleSpeed && selectedTransform.Scale.y > scaleSpeed && selectedTransform.Scale.z > scaleSpeed)
                    {
                        selectedTransform.Scale -= glm::vec3(scaleSpeed);
                    }
                }
            }
        }
    }

    void initScene() {
        glEnable(GL_DEPTH_TEST);

        float cubeVertices[] = { -0.5f,-0.5f,-0.5f,0.0f,0.0f,-1.0f,0.0f,0.0f,0.5f,-0.5f,-0.5f,0.0f,0.0f,-1.0f,1.0f,0.0f,0.5f,0.5f,-0.5f,0.0f,0.0f,-1.0f,1.0f,1.0f,0.5f,0.5f,-0.5f,0.0f,0.0f,-1.0f,1.0f,1.0f,-0.5f,0.5f,-0.5f,0.0f,0.0f,-1.0f,0.0f,1.0f,-0.5f,-0.5f,-0.5f,0.0f,0.0f,-1.0f,0.0f,0.0f,-0.5f,-0.5f,0.5f,0.0f,0.0f,1.0f,0.0f,0.0f,0.5f,-0.5f,0.5f,0.0f,0.0f,1.0f,1.0f,0.0f,0.5f,0.5f,0.5f,0.0f,0.0f,1.0f,1.0f,1.0f,0.5f,0.5f,0.5f,0.0f,0.0f,1.0f,1.0f,1.0f,-0.5f,0.5f,0.5f,0.0f,0.0f,1.0f,0.0f,1.0f,-0.5f,-0.5f,0.5f,0.0f,0.0f,1.0f,0.0f,0.0f,-0.5f,0.5f,0.5f,-1.0f,0.0f,0.0f,1.0f,0.0f,-0.5f,0.5f,-0.5f,-1.0f,0.0f,0.0f,1.0f,1.0f,-0.5f,-0.5f,-0.5f,-1.0f,0.0f,0.0f,0.0f,1.0f,-0.5f,-0.5f,-0.5f,-1.0f,0.0f,0.0f,0.0f,1.0f,-0.5f,-0.5f,0.5f,-1.0f,0.0f,0.0f,0.0f,0.0f,-0.5f,0.5f,0.5f,-1.0f,0.0f,0.0f,1.0f,0.0f,0.5f,0.5f,0.5f,1.0f,0.0f,0.0f,1.0f,0.0f,0.5f,0.5f,-0.5f,1.0f,0.0f,0.0f,1.0f,1.0f,0.5f,-0.5f,-0.5f,1.0f,0.0f,0.0f,0.0f,1.0f,0.5f,-0.5f,-0.5f,1.0f,0.0f,0.0f,0.0f,1.0f,0.5f,-0.5f,0.5f,1.0f,0.0f,0.0f,0.0f,0.0f,0.5f,0.5f,0.5f,1.0f,0.0f,0.0f,1.0f,0.0f,-0.5f,-0.5f,-0.5f,0.0f,-1.0f,0.0f,0.0f,1.0f,0.5f,-0.5f,-0.5f,0.0f,-1.0f,0.0f,1.0f,1.0f,0.5f,-0.5f,0.5f,0.0f,-1.0f,0.0f,1.0f,0.0f,0.5f,-0.5f,0.5f,0.0f,-1.0f,0.0f,1.0f,0.0f,-0.5f,-0.5f,0.5f,0.0f,-1.0f,0.0f,0.0f,0.0f,-0.5f,-0.5f,-0.5f,0.0f,-1.0f,0.0f,0.0f,1.0f,-0.5f,0.5f,-0.5f,0.0f,1.0f,0.0f,0.0f,1.0f,0.5f,0.5f,-0.5f,0.0f,1.0f,0.0f,1.0f,1.0f,0.5f,0.5f,0.5f,0.0f,1.0f,0.0f,1.0f,0.0f,0.5f,0.5f,0.5f,0.0f,1.0f,0.0f,1.0f,0.0f,-0.5f,0.5f,0.5f,0.0f,1.0f,0.0f,0.0f,0.0f,-0.5f,0.5f,-0.5f,0.0f,1.0f,0.0f,0.0f,1.0f };
        unsigned int cubeVBO; glGenVertexArrays(1, &m_CubeVAO); glGenBuffers(1, &cubeVBO); glBindVertexArray(m_CubeVAO); glBindBuffer(GL_ARRAY_BUFFER, cubeVBO); glBufferData(GL_ARRAY_BUFFER, sizeof(cubeVertices), cubeVertices, GL_STATIC_DRAW); glVertexAttribPointer(0, 3, GL_FLOAT, GL_FALSE, 8 * sizeof(float), (void*)0); glEnableVertexAttribArray(0); glVertexAttribPointer(1, 3, GL_FLOAT, GL_FALSE, 8 * sizeof(float), (void*)(3 * sizeof(float))); glEnableVertexAttribArray(1); glVertexAttribPointer(2, 2, GL_FLOAT, GL_FALSE, 8 * sizeof(float), (void*)(6 * sizeof(float))); glEnableVertexAttribArray(2);

        float pyramidVertices[] = { -0.5f,-0.5f,-0.5f,0.0f,-1.0f,0.0f,0.0f,0.0f,0.5f,-0.5f,-0.5f,0.0f,-1.0f,0.0f,1.0f,0.0f,0.5f,-0.5f,0.5f,0.0f,-1.0f,0.0f,1.0f,1.0f,0.5f,-0.5f,0.5f,0.0f,-1.0f,0.0f,1.0f,1.0f,-0.5f,-0.5f,0.5f,0.0f,-1.0f,0.0f,0.0f,1.0f,-0.5f,-0.5f,-0.5f,0.0f,-1.0f,0.0f,0.0f,0.0f,-0.5f,-0.5f,0.5f,0.0f,0.447f,0.894f,0.0f,0.0f,0.5f,-0.5f,0.5f,0.0f,0.447f,0.894f,1.0f,0.0f,0.0f,0.5f,0.0f,0.0f,0.447f,0.894f,0.5f,1.0f,0.5f,-0.5f,0.5f,0.894f,0.447f,0.0f,0.0f,0.0f,0.5f,-0.5f,-0.5f,0.894f,0.447f,0.0f,1.0f,0.0f,0.0f,0.5f,0.0f,0.894f,0.447f,0.0f,0.5f,1.0f,0.5f,-0.5f,-0.5f,0.0f,0.447f,-0.894f,0.0f,0.0f,-0.5f,-0.5f,-0.5f,0.0f,0.447f,-0.894f,1.0f,0.0f,0.0f,0.5f,0.0f,0.0f,0.447f,-0.894f,0.5f,1.0f,-0.5f,-0.5f,-0.5f,-0.894f,0.447f,0.0f,0.0f,0.0f,-0.5f,-0.5f,0.5f,-0.894f,0.447f,0.0f,1.0f,0.0f,0.0f,0.5f,0.0f,-0.894f,0.447f,0.0f,0.5f,1.0f };
        unsigned int pyramidVBO; glGenVertexArrays(1, &m_PyramidVAO); glGenBuffers(1, &pyramidVBO); glBindVertexArray(m_PyramidVAO); glBindBuffer(GL_ARRAY_BUFFER, pyramidVBO); glBufferData(GL_ARRAY_BUFFER, sizeof(pyramidVertices), pyramidVertices, GL_STATIC_DRAW); glVertexAttribPointer(0, 3, GL_FLOAT, GL_FALSE, 8 * sizeof(float), (void*)0); glEnableVertexAttribArray(0); glVertexAttribPointer(1, 3, GL_FLOAT, GL_FALSE, 8 * sizeof(float), (void*)(3 * sizeof(float))); glEnableVertexAttribArray(1); glVertexAttribPointer(2, 2, GL_FLOAT, GL_FALSE, 8 * sizeof(float), (void*)(6 * sizeof(float))); glEnableVertexAttribArray(2);

        m_SceneObjects.push_back({ Transform(glm::vec3(0.0f, 0.0f, 0.0f)), m_CubeVAO, 36 });
        m_SceneObjects.push_back({ Transform(glm::vec3(2.0f, 2.0f, -8.0f)), m_PyramidVAO, 18 });
        m_SceneObjects.push_back({ Transform(glm::vec3(-1.5f, -1.0f, -2.5f)), m_CubeVAO, 36 });
        m_SceneObjects.push_back({ Transform(glm::vec3(-1.3f, 1.0f, -1.5f), glm::vec3(0), glm::vec3(0.5f)), m_PyramidVAO, 18 });

        m_BrickTexture = new Texture("textures/bricks.jpg");
    }
private:
    GLFWWindowImpl* m_Window;
    Shader* m_Shader;
    Camera3D* m_Camera;
    Texture* m_BrickTexture;

    unsigned int m_CubeVAO;
    unsigned int m_PyramidVAO;
    std::vector<SceneObject> m_SceneObjects;

    enum ControllableObject { CONTROL_CAMERA, CONTROL_OBJECT };
    ControllableObject selectedObject = CONTROL_CAMERA;
    int m_SelectedObjectIndex = 0;

    float deltaTime = 0.0f, lastFrame = 0.0f;
    float lastX = 400, lastY = 300;
    bool firstMouse = true;
};

int main() {
    Application app;
    app.Run();
    return 0;
} */