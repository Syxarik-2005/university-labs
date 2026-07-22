import numpy as np
import matplotlib.pyplot as plt
from scipy.special import j0, j1, jn_zeros
from matplotlib.animation import FuncAnimation

# ==========================================
# 1. ПАРАМЕТРЫ ЗАДАЧИ (ВАРИАНТ 3)
# ==========================================
R_membrane = 5.0  # Радиус мембраны
c = 1.0  # Скорость распространения волны
M = 30  # Количество гармоник (членов ряда)

print("Рассчитываем параметры и готовим сетку...")

# Корни функции Бесселя и собственные частоты
mu = jn_zeros(0, M)
w = c * mu / R_membrane

# Создаем полярную сетку
r = np.linspace(0, R_membrane, 60)
theta = np.linspace(0, 2 * np.pi, 60)
R_grid, Theta_grid = np.meshgrid(r, theta)

# Перевод в декартовы координаты для 3D графика
X = R_grid * np.cos(Theta_grid)
Y = R_grid * np.sin(Theta_grid)

# Предрасчет пространственных мод (чтобы анимация не тормозила)
spatial_modes = np.zeros((M, R_grid.shape[0], R_grid.shape[1]))
D_m = np.zeros(M)

for i in range(M):
    mu_m = mu[i]
    w_m = w[i]
    A_m = 8.0 / (mu_m * j1(mu_m))
    D_m[i] = A_m / (w_m ** 2 - 4 * np.pi ** 2)
    spatial_modes[i] = j0(mu_m * R_grid / R_membrane)


# Функция расчета смещения Z в момент времени t
def compute_Z(t):
    Z = np.zeros_like(R_grid)
    for i in range(M):
        w_m = w[i]
        # Зависимость от времени T_m(t)
        T_m = D_m[i] * (np.sin(2 * np.pi * t) - (2 * np.pi / w_m) * np.sin(w_m * t))
        # Наложение на форму мембраны
        Z += T_m * spatial_modes[i]
    return Z


# ==========================================
# 2. НАСТРОЙКА ФИГУРЫ И АНИМАЦИИ
# ==========================================
fig = plt.figure(figsize=(10, 8))
ax = fig.add_subplot(111, projection='3d')

# Настройки времени для анимации
t_max = 3.0  # Длительность симуляции (3 секунды)
frames_count = 120  # Количество кадров
times = np.linspace(0, t_max, frames_count)


def animate(i):
    ax.clear()  # Очищаем предыдущий кадр
    t = times[i]
    Z = compute_Z(t)

    # Рисуем новую поверхность
    # vmin и vmax фиксируют шкалу цветов, чтобы она не "моргала"
    surf = ax.plot_surface(X, Y, Z, cmap='coolwarm', edgecolor='none',
                           vmin=-0.4, vmax=0.4, alpha=0.9)

    # Жестко фиксируем оси, чтобы график не прыгал
    ax.set_zlim(-0.5, 0.5)
    ax.set_xlim(-R_membrane, R_membrane)
    ax.set_ylim(-R_membrane, R_membrane)

    ax.set_title(f'Вынужденные колебания мембраны (Вариант 3)\nВремя t = {t:.2f} с', fontsize=14)
    ax.set_xlabel('Ось X')
    ax.set_ylabel('Ось Y')
    ax.set_zlabel('Смещение u')

    # Убираем сетку на фоне для красоты
    ax.grid(False)

    # Фиксированный угол обзора
    ax.view_init(elev=25, azim=45)
    return surf,


print("Запуск анимации...")
# Интервал 30 мс (примерно 33 кадра в секунду)
ani = FuncAnimation(fig, animate, frames=frames_count, interval=30, blit=False)

plt.tight_layout()
plt.show()