#pragma once

enum class EventType {
    None = 0,
    WindowClose,
    KeyPressed,
    MouseMoved
};

class Event {
public:
    virtual ~Event() = default;
    virtual EventType GetEventType() const = 0;
};