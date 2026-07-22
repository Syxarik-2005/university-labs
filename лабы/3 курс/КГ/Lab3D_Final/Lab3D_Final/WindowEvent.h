#pragma once
#include "Event.h"

class WindowCloseEvent : public Event {
public:
    WindowCloseEvent() = default;
    EventType GetEventType() const override { return EventType::WindowClose; }
};