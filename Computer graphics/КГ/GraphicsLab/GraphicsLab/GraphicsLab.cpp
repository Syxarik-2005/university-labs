#include <iostream>
#include <vector>
#include <string>
#include <glad/glad.h>
#include <GLFW/glfw3.h>
#include "GLFWWindowImpl.h"
#include "Shader.h"
#include "Camera3D.h"
#include "Transform.h"
#include "Event.h"
#include "KeyEvent.h"
#include "MouseEvent.h"

class Application
{
public:
    Application() {
        m_Window = new GLFWWindowImpl(800, 600, "Final Stable Version!");
        m_Window->SetEventCallback([this](Event& e) { OnEvent(e); });

        // --- ВОЗВРАЩАЕМ ШЕЙДЕРЫ ПРЯМО В КОД ---
        const char* vertexShaderSource = "#version 330 core\nlayout (location = 0) in vec3 aPos; layout (location = 1) in vec3 aNormal; out vec3 FragPos; out vec3 Normal; uniform mat4 model; uniform mat4 view; uniform mat4 projection; void main(){ FragPos = vec3(model * vec4(aPos, 1.0)); Normal = mat3(transpose(inverse(model))) * aNormal; gl_Position = projection * view * vec4(FragPos, 1.0); }";
        const char* fragmentShaderSource = "#version 330 core\nout vec4 FragColor; in vec3 Normal; in vec3 FragPos; uniform vec3 lightPos; uniform vec3 viewPos; uniform vec3 lightColor; uniform vec3 objectColor; void main(){ float ambientStrength = 0.2; vec3 ambient = ambientStrength * lightColor; vec3 norm = normalize(Normal); vec3 lightDir = normalize(lightPos - FragPos); float diff = max(dot(norm, lightDir), 0.0); vec3 diffuse = diff * lightColor; vec3 result = (ambient + diffuse) * objectColor; FragColor = vec4(result, 1.0); }";
        m_Shader = new Shader(vertexShaderSource, fragmentShaderSource);

        m_Camera = new Camera3D(glm::vec3(0.0f, 0.0f, 5.0f));
        initScene();
    }
    ~Application() {
        glDeleteVertexArrays(1, &m_CubeVAO);
        delete m_Window;
        delete m_Shader;
        delete m_Camera;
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
            m_Shader->setVec3("lightColor", glm::vec3(1.0f));
            m_Shader->setVec3("lightPos", glm::vec3(1.2f, 1.0f, 2.0f));
            m_Shader->setVec3("viewPos", m_Camera->Position);
            glm::mat4 projection = glm::perspective(glm::radians(45.0f), 800.0f / 600.0f, 0.1f, 100.0f); //создаю матрицу проекции с помощью glm::perspective
            glm::mat4 view = m_Camera->GetViewMatrix();
            m_Shader->setMat4("projection", projection);
            m_Shader->setMat4("view", view);
            for (size_t i = 0; i < m_CubeTransforms.size(); ++i) {
                // Мы больше не вращаем кубы автоматически, чтобы лучше видеть результат управления
                // m_CubeTransforms[i].Rotation.y += 15.0f * deltaTime * (i + 1);
                m_Shader->setVec3("objectColor", m_CubeColors[i]);
                m_Shader->setMat4("model", m_CubeTransforms[i].getModelMatrix());
                glBindVertexArray(m_CubeVAO);
                glDrawArrays(GL_TRIANGLES, 0, 36);
            }
            m_Window->OnUpdate();
        }
    }
    void OnEvent(Event& e) {
        if (e.GetEventType() == EventType::KeyPressed) {
            KeyPressedEvent& event = static_cast<KeyPressedEvent&>(e);
            int keyCode = event.GetKeyCode();
            if (keyCode == GLFW_KEY_TAB) {
                selectedObject = (selectedObject == CONTROL_CAMERA) ? CONTROL_CUBE : CONTROL_CAMERA;
                std::cout << "Control switched to: " << (selectedObject == CONTROL_CAMERA ? "CAMERA" : "CUBE mode") << std::endl;
            }
            if (keyCode >= GLFW_KEY_1 && keyCode <= GLFW_KEY_4) {
                m_SelectedCubeIndex = keyCode - GLFW_KEY_1;
                std::cout << "Selected Cube: " << m_SelectedCubeIndex + 1 << std::endl;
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
            if (m_SelectedCubeIndex < m_CubeTransforms.size()) {
                Transform& selectedTransform = m_CubeTransforms[m_SelectedCubeIndex];
                float speed = 2.5f * deltaTime;
                float rotationSpeed = 50.0f * deltaTime;
                float scaleSpeed = 1.0f * deltaTime;
                if (glfwGetKey(nativeWindow, GLFW_KEY_W) == GLFW_PRESS) selectedTransform.Position.z -= speed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_S) == GLFW_PRESS) selectedTransform.Position.z += speed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_A) == GLFW_PRESS) selectedTransform.Position.x -= speed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_D) == GLFW_PRESS) selectedTransform.Position.x += speed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_E) == GLFW_PRESS) selectedTransform.Rotation.y += rotationSpeed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_Q) == GLFW_PRESS) selectedTransform.Rotation.y -= rotationSpeed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_R) == GLFW_PRESS) selectedTransform.Rotation.x += rotationSpeed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_F) == GLFW_PRESS) selectedTransform.Rotation.x -= rotationSpeed;
                if (glfwGetKey(nativeWindow, GLFW_KEY_EQUAL) == GLFW_PRESS) selectedTransform.Scale += glm::vec3(scaleSpeed);
                if (glfwGetKey(nativeWindow, GLFW_KEY_MINUS) == GLFW_PRESS) selectedTransform.Scale -= glm::vec3(scaleSpeed);
            }
        }
    }
    void initScene() {
        glEnable(GL_DEPTH_TEST);
        m_CubeTransforms.emplace_back(Transform(glm::vec3(0.0f, 0.0f, 0.0f)));
        m_CubeColors.push_back(glm::vec3(1.0f, 0.5f, 0.31f));
        m_CubeTransforms.emplace_back(Transform(glm::vec3(2.0f, 5.0f, -15.0f)));
        m_CubeColors.push_back(glm::vec3(0.2f, 0.8f, 0.3f));
        m_CubeTransforms.emplace_back(Transform(glm::vec3(-1.5f, -2.2f, -2.5f)));
        m_CubeColors.push_back(glm::vec3(0.3f, 0.4f, 1.0f));
        m_CubeTransforms.emplace_back(Transform(glm::vec3(-1.3f, 1.0f, -1.5f)));
        m_CubeColors.push_back(glm::vec3(1.0f, 1.0f, 0.2f));
        float vertices[] = { -0.5f,-0.5f,-0.5f,0.0f,0.0f,-1.0f,0.5f,-0.5f,-0.5f,0.0f,0.0f,-1.0f,0.5f,0.5f,-0.5f,0.0f,0.0f,-1.0f,0.5f,0.5f,-0.5f,0.0f,0.0f,-1.0f,-0.5f,0.5f,-0.5f,0.0f,0.0f,-1.0f,-0.5f,-0.5f,-0.5f,0.0f,0.0f,-1.0f,-0.5f,-0.5f,0.5f,0.0f,0.0f,1.0f,0.5f,-0.5f,0.5f,0.0f,0.0f,1.0f,0.5f,0.5f,0.5f,0.0f,0.0f,1.0f,0.5f,0.5f,0.5f,0.0f,0.0f,1.0f,-0.5f,0.5f,0.5f,0.0f,0.0f,1.0f,-0.5f,-0.5f,0.5f,0.0f,0.0f,1.0f,-0.5f,0.5f,0.5f,-1.0f,0.0f,0.0f,-0.5f,0.5f,-0.5f,-1.0f,0.0f,0.0f,-0.5f,-0.5f,-0.5f,-1.0f,0.0f,0.0f,-0.5f,-0.5f,-0.5f,-1.0f,0.0f,0.0f,-0.5f,-0.5f,0.5f,-1.0f,0.0f,0.0f,-0.5f,0.5f,0.5f,-1.0f,0.0f,0.0f,0.5f,0.5f,0.5f,1.0f,0.0f,0.0f,0.5f,0.5f,-0.5f,1.0f,0.0f,0.0f,0.5f,-0.5f,-0.5f,1.0f,0.0f,0.0f,0.5f,-0.5f,-0.5f,1.0f,0.0f,0.0f,0.5f,-0.5f,0.5f,1.0f,0.0f,0.0f,0.5f,0.5f,0.5f,1.0f,0.0f,0.0f,-0.5f,-0.5f,-0.5f,0.0f,-1.0f,0.0f,0.5f,-0.5f,-0.5f,0.0f,-1.0f,0.0f,0.5f,-0.5f,0.5f,0.0f,-1.0f,0.0f,0.5f,-0.5f,0.5f,0.0f,-1.0f,0.0f,-0.5f,-0.5f,0.5f,0.0f,-1.0f,0.0f,-0.5f,-0.5f,-0.5f,0.0f,-1.0f,0.0f,-0.5f,0.5f,-0.5f,0.0f,1.0f,0.0f,0.5f,0.5f,-0.5f,0.0f,1.0f,0.0f,0.5f,0.5f,0.5f,0.0f,1.0f,0.0f,0.5f,0.5f,0.5f,0.0f,1.0f,0.0f,-0.5f,0.5f,0.5f,0.0f,1.0f,0.0f,-0.5f,0.5f,-0.5f,0.0f,1.0f,0.0f };
        unsigned int VBO;
        glGenVertexArrays(1, &m_CubeVAO);
        glGenBuffers(1, &VBO);
        glBindVertexArray(m_CubeVAO);
        glBindBuffer(GL_ARRAY_BUFFER, VBO);
        glBufferData(GL_ARRAY_BUFFER, sizeof(vertices), vertices, GL_STATIC_DRAW); //загружаю массив vertices (в котором лежат и координаты, и нормали) в память видеокарты
        glVertexAttribPointer(0, 3, GL_FLOAT, GL_FALSE, 6 * sizeof(float), (void*)0); //объясняю OpenGL, как разбирать эти данные : "первые 3 числа — это позиция (атрибут 0)
        glEnableVertexAttribArray(0);
        glVertexAttribPointer(1, 3, GL_FLOAT, GL_FALSE, 6 * sizeof(float), (void*)(3 * sizeof(float)));// следующие 3 — это нормаль (атрибут 1)
        glEnableVertexAttribArray(1);
    }
private:
    GLFWWindowImpl* m_Window;
    Shader* m_Shader;
    Camera3D* m_Camera;
    unsigned int m_CubeVAO;
    std::vector<Transform> m_CubeTransforms;
    std::vector<glm::vec3> m_CubeColors;
    enum ControllableObject { CONTROL_CAMERA, CONTROL_CUBE };
    ControllableObject selectedObject = CONTROL_CAMERA;
    int m_SelectedCubeIndex = 0;
    float deltaTime = 0.0f, lastFrame = 0.0f;
    float lastX = 400, lastY = 300;
    bool firstMouse = true;
};

int main()
{
    Application app;
    app.Run();
    return 0;
}