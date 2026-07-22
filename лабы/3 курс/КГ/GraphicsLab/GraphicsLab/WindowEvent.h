#pragma once
#include "Event.h"

// Событие закрытия окна
class WindowCloseEvent : public Event
{
public:
    WindowCloseEvent() = default;
    EventType GetEventType() const override { return EventType::WindowClose; }
};