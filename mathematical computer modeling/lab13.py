import numpy as np
import matplotlib.pyplot as plt
from mpl_toolkits.mplot3d import Axes3D

# ==========================================
# 1. АНАЛИТИЧЕСКОЕ РЕШЕНИЕ (ВАРИАНТ 3)
# ==========================================
def u_solution(x, t):
    """Точное фундаментальное решение уравнения теплопроводности"""
    # Предотвращаем деление на ноль при t = 0
    t_safe = np.where(t == 0, 1e-10, t)
    return (1.0 / (2.0 * np.sqrt(np.pi * t_safe))) * np.exp(-x**2 / (4.0 * t_safe))

# Сетки пространственных координат и времени
x_vals = np.linspace(-5, 5, 500)
times = [0.05, 0.2, 0.5, 1.0, 3.0]  # Моменты времени для 2D-графика

# Сетка для 3D-графика
t_vals = np.linspace(0.05, 3.0, 100)
X, T = np.meshgrid(x_vals, t_vals)
Z = u_solution(X, T)

# ==========================================
# 2. ПОДГОТОВКА И ОТРИСОВКА ГРАФИКОВ
# ==========================================
fig = plt.figure(figsize=(15, 6))
fig.suptitle('Моделирование растекания теплового импульса (Вариант 3)', fontsize=16)

# --- График 1: 2D срезы в различные моменты времени ---
ax1 = fig.add_subplot(1, 2, 1)
for t_val in times:
    ax1.plot(x_vals, u_solution(x_vals, t_val), lw=2, label=f't = {t_val}')
ax1.set_title('Профиль температуры u(x, t)')
ax1.set_xlabel('Координата x')
ax1.set_ylabel('Температура u')
ax1.grid(True, linestyle='--')
ax1.legend(fontsize=11)

# --- График 2: 3D Поверхность теплового рельефа ---
ax2 = fig.add_subplot(1, 2, 2, projection='3d')
surf = ax2.plot_surface(X, T, Z, cmap='plasma', edgecolor='none')
ax2.set_title('Эволюция температурного поля во времени')
ax2.set_xlabel('Координата x')
ax2.set_ylabel('Время t')
ax2.set_zlabel('Температура u')
ax2.view_init(elev=25, azim=45)

plt.tight_layout()
plt.show()