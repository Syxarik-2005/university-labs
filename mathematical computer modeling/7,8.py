import numpy as np
import matplotlib.pyplot as plt
from mpl_toolkits.mplot3d import Axes3D

# ==========================================
# ПАРАМЕТРЫ ЗАДАЧИ 2 (ВАРИАНТ 18)
# ==========================================
L = 8.0


def u_mixed_neumann(x, t):
    """Точное решение смешанной задачи с условиями Неймана (вариант 18)"""
    return 1.0 + (1.0 / 15.0) * np.sin(135 * np.pi * t) * np.cos(15 * np.pi * x)


# ==========================================
# 1. ПОСТРОЕНИЕ 2D ГРАФИКОВ (ПРОФИЛИ СТРУНЫ)
# ==========================================
# УВЕЛИЧИВАЕМ РАЗРЕШЕНИЕ: 4000 точек, чтобы 60 волн были гладкими!
x_2d = np.linspace(0, L, 4000)

# Берем доли от периода T = 2/135 ~ 0.0148 сек
T_period = 2.0 / 135.0
times = [0, T_period / 8, T_period / 4, T_period * 3 / 8]

fig, axes = plt.subplots(2, 2, figsize=(14, 8))
fig.suptitle('Задача 2: Свободные колебания струны (Условия Неймана)', fontsize=16)

for idx, ax in enumerate(axes.flatten()):
    t = times[idx]
    u_vals = u_mixed_neumann(x_2d, t)

    ax.plot(x_2d, u_vals, 'r-', linewidth=2)
    ax.set_title(f'Профиль струны в момент t ≈ {t:.4f} с', fontsize=12)
    ax.set_xlabel('x')
    ax.set_ylabel('u(x, t)')

    # СУЖАЕМ ОСЬ Y, чтобы показать саму волну, а не пустую пустоту!
    ax.set_ylim(0.9, 1.1)
    ax.grid(True, linestyle='--')
    ax.axhline(y=1.0, color='k', linestyle='--', alpha=0.5, label='Положение равновесия (u=1)')
    if idx == 0:
        ax.legend()

plt.tight_layout()
plt.show()

# ==========================================
# 2. ПОСТРОЕНИЕ 3D ГРАФИКА (СТОЯЧАЯ ВОЛНА)
# ==========================================
# Чтобы 3D график не сливался в кашу, построим "зум" на небольшом участке струны
x_3d = np.linspace(0, 2.0, 500)  # Показываем только от 0 до 2
t_3d = np.linspace(0, T_period * 2, 200)  # Показываем 2 полных периода по времени

X, T = np.meshgrid(x_3d, t_3d)
Z = u_mixed_neumann(X, T)

fig3d = plt.figure(figsize=(12, 8))
ax3d = fig3d.add_subplot(111, projection='3d')

surf = ax3d.plot_surface(X, T, Z, cmap='plasma', edgecolor='none')

ax3d.set_title('Задача 2: 3D-поверхность колебаний (участок x ∈ [0, 2])', fontsize=14)
ax3d.set_xlabel('Координата x')
ax3d.set_ylabel('Время t')
ax3d.set_zlabel('Смещение u(x,t)')
ax3d.view_init(elev=35, azim=-45)

plt.tight_layout()
plt.show()