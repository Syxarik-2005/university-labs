import numpy as np
import matplotlib.pyplot as plt
from scipy.integrate import quad

# ==========================================
# 1. ЗАДАНИЕ ИСХОДНЫХ ФУНКЦИЙ
# ==========================================

def f(x):
    """Правая часть уравнения f(x) (внешнее воздействие)"""
    return np.exp(-x**2 / 4.0)

def G(x):
    """Функция Грина G(x) (импульсная характеристика)"""
    # Функция Хевисайда: G(x) = 0 при x < 0
    return np.where(x > 0, np.exp(-x) * np.sin(x), 0.0)

def convolution_integrand(t, x):
    """Подынтегральное выражение для свертки G(x-t) * f(t)"""
    return G(x - t) * f(t)

def y_solution(x_val):
    """Численное вычисление интеграла свертки для конкретной точки x"""
    # Нижний предел -infty, верхний x (т.к. при t > x функция G(x-t) = 0)
    integral, _ = quad(convolution_integrand, -np.inf, x_val, args=(x_val,))
    return integral

# ==========================================
# 2. ПОДГОТОВКА ДАННЫХ ДЛЯ ГРАФИКОВ
# ==========================================
# Задаем массив координат x
x_vals = np.linspace(-10, 10, 500)

# Вычисляем значения функций
f_vals = f(x_vals)
G_vals = G(x_vals)

# Вычисляем решение y(x) векторизованно (в цикле для каждого x)
y_vals = np.array([y_solution(xi) for xi in x_vals])

# ==========================================
# 3. ПОСТРОЕНИЕ ГРАФИКОВ
# ==========================================
fig, axes = plt.subplots(3, 1, figsize=(10, 12))
fig.suptitle('Решение ОДУ методом преобразования Фурье (Вариант 3)', fontsize=16)

# График 1: Правая часть f(x)
axes[0].plot(x_vals, f_vals, 'b-', lw=2.5)
axes[0].set_title('Правая часть уравнения: $f(x) = e^{-x^2/4}$', fontsize=12)
axes[0].set_ylabel('f(x)')
axes[0].grid(True, linestyle='--')

# График 2: Функция Грина G(x)
axes[1].plot(x_vals, G_vals, 'g-', lw=2.5)
axes[1].set_title('Функция Грина: $G(x) = e^{-x} \sin(x) \cdot H(x)$', fontsize=12)
axes[1].set_ylabel('G(x)')
axes[1].grid(True, linestyle='--')

# График 3: Итоговое решение y(x)
axes[2].plot(x_vals, y_vals, 'r-', lw=2.5)
axes[2].set_title('Итоговое решение (Свёртка): $y(x) = (G * f)(x)$', fontsize=12)
axes[2].set_xlabel('Координата x')
axes[2].set_ylabel('y(x)')
axes[2].grid(True, linestyle='--')

plt.tight_layout()
plt.show()