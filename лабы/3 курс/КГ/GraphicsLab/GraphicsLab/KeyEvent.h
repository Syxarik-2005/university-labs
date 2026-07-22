#pragma once
#include "Event.h"

// Событие нажатия клавиши
class KeyPressedEvent : public Event
{
public:
    KeyPressedEvent(int keycode) : m_KeyCode(keycode) {}
    int GetKeyCode() const { return m_KeyCode; }
    EventType GetEventType() const override { return EventType::KeyPressed; }
private:
    int m_KeyCode;
};