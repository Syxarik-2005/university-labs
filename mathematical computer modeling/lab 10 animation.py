import numpy as np
import matplotlib.pyplot as plt
from matplotlib.animation import FuncAnimation


# ==========================================
# 1. ФУНКЦИИ РАСЧЕТА ТЕМПЕРАТУРЫ (ВАРИАНТ 3)
# ==========================================

# --- Задание 1: Задача Коши ---
def u_cauchy(x, t):
    """Точное решение: u(x,t) = (t + 1) * exp(-t) * cos(x)"""
    return (t + 1) * np.exp(-t) * np.cos(x)


# --- Задание 2: Смешанная задача (Ряд Фурье) ---
L = 7.0
M = 20  # Количество гармоник


def u_fourier(x, t):
    """Решение в виде ряда Фурье для L=7"""
    u_val = np.zeros_like(x)
    for k in range(1, M + 1):
        n = 2 * k - 1
        a_n = 8.0 / (np.pi ** 3 * n ** 3)
        exp_term = np.exp(-((n * np.pi / L) ** 2) * t)
        sin_term = np.sin(n * np.pi * x / L)
        u_val += a_n * exp_term * sin_term
    return u_val


# ==========================================
# 2. НАСТРОЙКА ФИГУРЫ И ОСЕЙ
# ==========================================
fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(14, 6))
fig.suptitle('Анимация распространения тепла (Вариант 3)', fontsize=16)

# Сетки пространственных координат
x_inf = np.linspace(-5, 5, 400)
x_fin = np.linspace(0, L, 400)

# --- Настройка левого графика (Задание 1) ---
ax1.set_xlim(-5, 5)
ax1.set_ylim(-1.1, 1.1)
ax1.set_title('Задача Коши (Бесконечный стержень)', fontsize=13)
ax1.set_xlabel('Координата x')
ax1.set_ylabel('Температура u(x, t)')
ax1.grid(True, linestyle='--')
ax1.axhline(0, color='black', linewidth=1)

line1, = ax1.plot([], [], 'b-', lw=3, label='Температура')
time_text1 = ax1.text(-4.5, 0.9, '', fontsize=12, bbox=dict(facecolor='white', alpha=0.8))
ax1.legend(loc='upper right')

# --- Настройка правого графика (Задание 2) ---
ax2.set_xlim(0, L)
ax2.set_ylim(0, 0.27)
ax2.set_title(f'Смешанная задача (Конечный стержень L={L})', fontsize=13)
ax2.set_xlabel('Координата x')
ax2.set_ylabel('Температура u(x, t)')
ax2.grid(True, linestyle='--')
ax2.axhline(0, color='black', linewidth=1)

# Точки закрепления температуры на краях (0 градусов)
ax2.plot([0, L], [0, 0], 'ko', markersize=8, label='Охладители (u=0)')

line2, = ax2.plot([], [], 'r-', lw=3, label='Температура')
time_text2 = ax2.text(0.5, 0.24, '', fontsize=12, bbox=dict(facecolor='white', alpha=0.8))
ax2.legend(loc='upper right')

# ==========================================
# 3. АНИМАЦИЯ
# ==========================================
t_max = 8.0  # Длительность симуляции (виртуальные секунды)
frames_count = 200  # Количество кадров
times = np.linspace(0, t_max, frames_count)


def init():
    line1.set_data([], [])
    time_text1.set_text('')
    line2.set_data([], [])
    time_text2.set_text('')
    return line1, time_text1, line2, time_text2


def animate(i):
    t = times[i]

    # Обновляем график 1
    y1 = u_cauchy(x_inf, t)
    line1.set_data(x_inf, y1)
    time_text1.set_text(f'Время t = {t:.2f}')

    # Обновляем график 2
    y2 = u_fourier(x_fin, t)
    line2.set_data(x_fin, y2)
    time_text2.set_text(f'Время t = {t:.2f}')

    return line1, time_text1, line2, time_text2


# Запуск (интервал 30мс дает плавные ~30 FPS)
ani = FuncAnimation(fig, animate, frames=frames_count, init_func=init, interval=30, blit=True)

plt.tight_layout()
plt.show()