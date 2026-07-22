#pragma once
#include "Event.h"

// Событие движения мыши
class MouseMovedEvent : public Event
{
public:
    MouseMovedEvent(float x, float y) : m_MouseX(x), m_MouseY(y) {}
    float GetX() const { return m_MouseX; }
    float GetY() const { return m_MouseY; }
    EventType GetEventType() const override { return EventType::MouseMoved; }
private:
    float m_MouseX, m_MouseY;
};