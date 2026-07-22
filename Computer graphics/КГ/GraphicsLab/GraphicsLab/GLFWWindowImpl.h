#pragma once
#include <functional>
#include "Event.h"

struct GLFWwindow;

// Класс-обертка над окном GLFW
class GLFWWindowImpl
{
public:
    using EventCallbackFn = std::function<void(Event&)>;
    GLFWWindowImpl(unsigned int width, unsigned int height, const char* title);
    ~GLFWWindowImpl();
    void OnUpdate();
    void SetEventCallback(const EventCallbackFn& callback);
    bool IsRunning() const;
    GLFWwindow* GetNativeWindow() const { return m_Window; }
private:
    GLFWwindow* m_Window;
    struct WindowData { EventCallbackFn EventCallback; };
    WindowData m_Data;
};

/*
Для управления я реализовал систему событий, как в задании. Мой класс GLFWWindowImpl с помощью колбэков GLFW (glfwSetKeyCallback, glfwSetCursorPosCallback) 
отлавливает действия пользователя. Когда событие происходит, он не обрабатывает его сам, а создает объект-событие (например, KeyPressedEvent) 
и передает его главному классу Application через специальную callback-функцию. Уже в методе Application::OnEvent я решаю, что делать:
переключить управляемый объект по Tab или выбрать другой куб по клавишам 1-4. 
А для плавного движения (WADS, вращение) я каждый кадр проверяю зажатые клавиши в функции processInput
*/