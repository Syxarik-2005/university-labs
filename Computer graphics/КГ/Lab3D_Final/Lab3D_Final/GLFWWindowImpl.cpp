#include "GLFWWindowImpl.h"
#include <glad/glad.h>
#include <GLFW/glfw3.h>
#include "KeyEvent.h"
#include "MouseEvent.h"
#include "WindowEvent.h"

GLFWWindowImpl::GLFWWindowImpl(unsigned int width, unsigned int height, const char* title) {
    glfwInit();
    glfwWindowHint(GLFW_CONTEXT_VERSION_MAJOR, 3);
    glfwWindowHint(GLFW_CONTEXT_VERSION_MINOR, 3);
    glfwWindowHint(GLFW_OPENGL_PROFILE, GLFW_OPENGL_CORE_PROFILE);

    m_Window = glfwCreateWindow(width, height, title, NULL, NULL);
    glfwMakeContextCurrent(m_Window);
    gladLoadGLLoader((GLADloadproc)glfwGetProcAddress);
    glfwSetWindowUserPointer(m_Window, &m_Data);
    glfwSetInputMode(m_Window, GLFW_CURSOR, GLFW_CURSOR_DISABLED);

    glfwSetWindowCloseCallback(m_Window, [](GLFWwindow* window) {
        WindowData& data = *(WindowData*)glfwGetWindowUserPointer(window);
        WindowCloseEvent event;
        data.EventCallback(event);
        });

    glfwSetKeyCallback(m_Window, [](GLFWwindow* window, int key, int scancode, int action, int mods) {
        WindowData& data = *(WindowData*)glfwGetWindowUserPointer(window);
        if (action == GLFW_PRESS) {
            KeyPressedEvent event(key);
            data.EventCallback(event);
        }
        });

    glfwSetCursorPosCallback(m_Window, [](GLFWwindow* window, double xpos, double ypos) {
        WindowData& data = *(WindowData*)glfwGetWindowUserPointer(window);
        MouseMovedEvent event((float)xpos, (float)ypos);
        data.EventCallback(event);
        });
}

GLFWWindowImpl::~GLFWWindowImpl() {
    glfwDestroyWindow(m_Window);
    glfwTerminate();
}

void GLFWWindowImpl::SetEventCallback(const EventCallbackFn& callback) {
    m_Data.EventCallback = callback;
}

bool GLFWWindowImpl::IsRunning() const {
    return !glfwWindowShouldClose(m_Window);
}

void GLFWWindowImpl::OnUpdate() {
    glfwPollEvents();
    glfwSwapBuffers(m_Window);
}