import numpy as np
import matplotlib.pyplot as plt
from matplotlib.animation import FuncAnimation


# ==========================================
# ЗАДАНИЕ 1: ФОРМУЛА ДАЛАМБЕРА (Бесконечная струна)
# ==========================================
def g(x):
    """Начальное отклонение"""
    return np.where((x >= -1) & (x <= 1), 1 - x ** 2, 0.0)


def H_0(x):
    """Первообразная начальной скорости"""
    res = np.zeros_like(x)
    mask_mid = (x >= -1) & (x <= 1)
    res[mask_mid] = 2 * x[mask_mid] ** 2
    res[x > 1] = 2.0
    res[x < -1] = 2.0
    return res


def u_cauchy(x, t):
    """Полное решение по Даламберу"""
    term1 = (g(x - t) + g(x + t)) / 2.0
    term2 = (H_0(x + t) - H_0(x - t)) / 2.0
    term3 = t ** 3  # Влияние внешней силы f = 6t
    return term1 + term2 + term3


# ==========================================
# ЗАДАНИЕ 2: МЕТОД ФУРЬЕ (Конечная струна)
# ==========================================
def u_fourier(x, t, terms=40):
    """Сумма ряда Фурье"""
    mu1 = np.pi / 2.0
    A1 = 1.0
    B1 = 16.0 / (np.pi ** 2) - 2.0 / np.pi

    # Первый член
    u = (A1 * np.cos(mu1 * t) + B1 * np.sin(mu1 * t)) * np.sin(mu1 * x)

    # Остальные члены
    for n in range(2, terms + 1):
        mu_n = np.pi * (2 * n - 1) / 2.0
        B_n = 16.0 / (np.pi ** 2 * (2 * n - 1) ** 2)
        u += B_n * np.sin(mu_n * t) * np.sin(mu_n * x)
    return u


# ==========================================
# НАСТРОЙКА ФИГУРЫ И АНИМАЦИИ
# ==========================================
fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(14, 6))
fig.suptitle('Лабораторная работа №8: Анимация колебаний (Вариант 3)', fontsize=16)

# Настройки левого графика (Задание 1)
x1_vals = np.linspace(-5, 5, 500)
line1, = ax1.plot([], [], 'b-', lw=3)
ax1.set_xlim(-5, 5)
ax1.set_ylim(-1, 10)  # Ограничиваем сверху, так как t^3 быстро растет
ax1.set_title('Задание 1: Бесконечная струна (Формула Даламбера)', fontsize=12)
ax1.set_xlabel('Координата x')
ax1.set_ylabel('Смещение u(x,t)')
ax1.grid(True)
time_text1 = ax1.text(0.05, 0.9, '', transform=ax1.transAxes, fontsize=12, bbox=dict(facecolor='white', alpha=0.7))

# Настройки правого графика (Задание 2)
x2_vals = np.linspace(0, 1, 300)
line2, = ax2.plot([], [], 'r-', lw=3)
ax2.set_xlim(0, 1)
ax2.set_ylim(-2.5, 2.5)  # Фиксируем высоту, чтобы видеть реальные колебания
ax2.set_title('Задание 2: Ограниченная струна (Метод Фурье)', fontsize=12)
ax2.set_xlabel('Координата x')
ax2.set_ylabel('Смещение u(x,t)')
ax2.grid(True)
time_text2 = ax2.text(0.05, 0.9, '', transform=ax2.transAxes, fontsize=12, bbox=dict(facecolor='white', alpha=0.7))

# Параметры времени
frames = 250
# Для Задания 1 пускаем время до 2.0 секунд (иначе струна улетит за потолок из-за t^3)
t_vals_1 = np.linspace(0, 2.0, frames)
# Для Задания 2 пускаем время до 4.0 секунд (ровно один полный период основного колебания)
t_vals_2 = np.linspace(0, 4.0, frames)


def init():
    line1.set_data([], [])
    line2.set_data([], [])
    time_text1.set_text('')
    time_text2.set_text('')
    return line1, line2, time_text1, time_text2


def animate(i):
    t1 = t_vals_1[i]
    t2 = t_vals_2[i]

    # Кадр для левого графика
    line1.set_data(x1_vals, u_cauchy(x1_vals, t1))
    time_text1.set_text(f'Время t = {t1:.2f}')

    # Кадр для правого графика
    line2.set_data(x2_vals, u_fourier(x2_vals, t2))
    time_text2.set_text(f'Время t = {t2:.2f}')

    return line1, line2, time_text1, time_text2


# Запуск анимации (interval=30 означает примерно 30 кадров в секунду)
ani = FuncAnimation(fig, animate, frames=frames, init_func=init, interval=30, blit=True)

plt.tight_layout()
plt.show()