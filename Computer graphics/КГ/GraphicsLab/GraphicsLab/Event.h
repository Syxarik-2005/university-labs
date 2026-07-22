#pragma once

// Перечисление всех возможных типов событий в нашей программе
enum class EventType { None = 0, WindowClose, KeyPressed, MouseMoved };

// Базовый, абстрактный класс для всех событий
class Event
{
public:
    virtual ~Event() = default;
    virtual EventType GetEventType() const = 0; // Каждое событие-наследник должно будет реализовать этот метод
};