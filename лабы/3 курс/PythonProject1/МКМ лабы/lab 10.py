import numpy as np
import matplotlib.pyplot as plt
from mpl_toolkits.mplot3d import Axes3D


# ==========================================
# ЗАДАНИЕ 1: Задача Коши (Бесконечный стержень)
# ==========================================
def u_cauchy(x, t):
    """Точное аналитическое решение Задания 1"""
    return (t + 1) * np.exp(-t) * np.cos(x)


# Сетки для Задания 1
x_inf = np.linspace(-5, 5, 200)
t_inf_2d = [0.0, 0.5, 1.0, 2.0, 4.0]  # Моменты времени для 2D

t_inf_3d = np.linspace(0, 5, 100)
X_inf, T_inf = np.meshgrid(x_inf, t_inf_3d)
Z_inf = u_cauchy(X_inf, T_inf)

# ==========================================
# ЗАДАНИЕ 2: Смешанная задача (Конечный стержень)
# ==========================================
L = 7.0
M = 20  # Количество членов ряда Фурье


def u_fourier(x, t):
    """Решение Задания 2 в виде ряда Фурье"""
    u_val = np.zeros_like(x)
    for k in range(1, M + 1):
        n = 2 * k - 1
        # Коэффициент a_n
        a_n = 8.0 / (np.pi ** 3 * n ** 3)
        # Экспоненциальный множитель (затухание)
        exp_term = np.exp(-((n * np.pi / L) ** 2) * t)
        # Пространственная гармоника
        sin_term = np.sin(n * np.pi * x / L)

        u_val += a_n * exp_term * sin_term
    return u_val


# Сетки для Задания 2
x_fin = np.linspace(0, L, 200)
t_fin_2d = [0.0, 1.0, 5.0, 10.0, 20.0]  # Моменты времени для 2D

t_fin_3d = np.linspace(0, 25, 100)
X_fin, T_fin = np.meshgrid(x_fin, t_fin_3d)
Z_fin = u_fourier(X_fin, T_fin)

# ==========================================
# ПОСТРОЕНИЕ ГРАФИКОВ
# ==========================================
fig = plt.figure(figsize=(16, 12))
fig.suptitle('Распространение тепла (Вариант 3)', fontsize=18)

# --- 1. Задача Коши (2D) ---
ax1 = fig.add_subplot(2, 2, 1)
for t in t_inf_2d:
    ax1.plot(x_inf, u_cauchy(x_inf, t), lw=2, label=f't = {t}')
ax1.set_title('Задание 1 (2D): Бесконечный стержень')
ax1.set_xlabel('Координата x')
ax1.set_ylabel('Температура u(x,t)')
ax1.grid(True, linestyle='--')
ax1.legend()

# --- 2. Задача Коши (3D) ---
ax2 = fig.add_subplot(2, 2, 2, projection='3d')
surf1 = ax2.plot_surface(X_inf, T_inf, Z_inf, cmap='plasma', edgecolor='none')
ax2.set_title('Задание 1 (3D): Поверхность распределения тепла')
ax2.set_xlabel('Координата x')
ax2.set_ylabel('Время t')
ax2.set_zlabel('Температура u')
ax2.view_init(elev=30, azim=45)

# --- 3. Смешанная задача (2D) ---
ax3 = fig.add_subplot(2, 2, 3)
for t in t_fin_2d:
    ax3.plot(x_fin, u_fourier(x_fin, t), lw=2, label=f't = {t}')
ax3.set_title('Задание 2 (2D): Конечный стержень (L=7)')
ax3.set_xlabel('Координата x')
ax3.set_ylabel('Температура u(x,t)')
ax3.grid(True, linestyle='--')
ax3.legend()

# --- 4. Смешанная задача (3D) ---
ax4 = fig.add_subplot(2, 2, 4, projection='3d')
surf2 = ax4.plot_surface(X_fin, T_fin, Z_fin, cmap='hot', edgecolor='none')
ax4.set_title('Задание 2 (3D): Поверхность остывания стержня')
ax4.set_xlabel('Координата x')
ax4.set_ylabel('Время t')
ax4.set_zlabel('Температура u')
ax4.view_init(elev=30, azim=-60)

plt.tight_layout()
plt.show()