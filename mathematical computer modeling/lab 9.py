import numpy as np
import matplotlib.pyplot as plt
from scipy.special import j0, j1, jn_zeros
from mpl_toolkits.mplot3d import Axes3D

# ==========================================
# ПАРАМЕТРЫ ЗАДАЧИ (ВАРИАНТ 3)
# ==========================================
R_membrane = 5.0  # Радиус мембраны
c = 1.0  # Скорость распространения волны
M = 30  # Количество членов ряда Фурье-Бесселя

# Вычисление первых M положительных корней функции Бесселя J0(x) = 0
mu = jn_zeros(0, M)
omega = c * mu / R_membrane  # Собственные частоты


# ==========================================
# ФУНКЦИЯ ВЫЧИСЛЕНИЯ СМЕЩЕНИЯ u(r, t)
# ==========================================
def u_membrane(r, t):
    u_val = np.zeros_like(r)
    for i in range(M):
        mu_m = mu[i]
        w_m = omega[i]

        # Вычисление коэффициентов по выведенным формулам
        A_m = 8.0 / (mu_m * j1(mu_m))
        D_m = A_m / (w_m ** 2 - 4 * np.pi ** 2)

        # Зависимость от времени T_m(t)
        T_m = D_m * (np.sin(2 * np.pi * t) - (2 * np.pi / w_m) * np.sin(w_m * t))

        # Суммирование ряда
        u_val += T_m * j0(mu_m * r / R_membrane)

    return u_val


# ==========================================
# СОЗДАНИЕ СЕТКИ ДЛЯ 3D ГРАФИКА
# ==========================================
# Полярные координаты
r_vals = np.linspace(0, R_membrane, 50)
theta_vals = np.linspace(0, 2 * np.pi, 50)
R_grid, Theta_grid = np.meshgrid(r_vals, theta_vals)

# Переход к декартовым координатам для отрисовки
X = R_grid * np.cos(Theta_grid)
Y = R_grid * np.sin(Theta_grid)

# ==========================================
# ПОСТРОЕНИЕ 3D ГРАФИКОВ ДЛЯ РАЗНЫХ МОМЕНТОВ ВРЕМЕНИ
# ==========================================
times = [0.1, 0.25, 0.5, 0.8]  # Выбранные моменты времени t

fig = plt.figure(figsize=(14, 10))
fig.suptitle('Вынужденные колебания круглой мембраны (Вариант 3)', fontsize=16)

for idx, t in enumerate(times):
    ax = fig.add_subplot(2, 2, idx + 1, projection='3d')

    # Вычисление смещения Z = u(r, t)
    Z = u_membrane(R_grid, t)

    # Построение поверхности
    surf = ax.plot_surface(X, Y, Z, cmap='coolwarm', edgecolor='none', alpha=0.9)

    # Настройки осей и отображения
    ax.set_zlim(-0.5, 0.5)
    ax.set_title(f'Момент времени t = {t} с', fontsize=12)
    ax.set_xlabel('X')
    ax.set_ylabel('Y')
    ax.set_zlabel('Смещение u')

    # Убираем лишние элементы для эстетики
    ax.grid(False)
    ax.view_init(elev=25, azim=45)

plt.tight_layout()
plt.show()