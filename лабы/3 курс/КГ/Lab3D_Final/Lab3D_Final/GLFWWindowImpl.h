#pragma once
#include <functional>
#include "Event.h"

struct GLFWwindow;

class GLFWWindowImpl {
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
    struct WindowData {
        EventCallbackFn EventCallback;
    };
    WindowData m_Data;
};