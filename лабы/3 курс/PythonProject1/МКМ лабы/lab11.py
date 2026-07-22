import numpy as np
import matplotlib.pyplot as plt
from scipy.special import j0, j1, jn_zeros
from scipy.integrate import quad
from mpl_toolkits.mplot3d import Axes3D


# 1. ПАРАМЕТРЫ ЗАДАЧИ (ВАРИАНТ 3)
R_cyl = 5.0  # Радиус цилиндра
a_sq = 1.0  # Коэффициент температуропроводности
M = 40  # Количество членов ряда Фурье-Бесселя


# Функция начального распределения температуры
def phi(r):
    return 1 - r ** 3


# 2. РАСЧЕТ КОЭФФИЦИЕНТОВ РЯДА
mu = jn_zeros(0, M)  # Корни функции Бесселя J0
A_n = np.zeros(M)

# Численное интегрирование для поиска A_n
for i in range(M):
    mu_n = mu[i]


    # Подынтегральное выражение: r * phi(r) * J0(mu_n * r / R)
    def integrand(r):
        return r * phi(r) * j0(mu_n * r / R_cyl)


    integral_val, _ = quad(integrand, 0, R_cyl)

    # Формула коэффициента
    A_n[i] = (2.0 / (R_cyl ** 2 * j1(mu_n) ** 2)) * integral_val


# 3. ФУНКЦИЯ ТЕМПЕРАТУРЫ u(r, t)
def u_cylinder(r, t):
    u_val = np.zeros_like(r)
    for i in range(M):
        mu_n = mu[i]
        # Экспоненциальное затухание по времени
        exp_term = np.exp(-a_sq * (mu_n / R_cyl) ** 2 * t)
        # Пространственная функция Бесселя
        bessel_term = j0(mu_n * r / R_cyl)

        u_val += A_n[i] * exp_term * bessel_term
    return u_val


# 4. ПОСТРОЕНИЕ ГРАФИКОВ
fig = plt.figure(figsize=(15, 10))
fig.suptitle('Распространение тепла в бесконечном цилиндре (Вариант 3)', fontsize=16)

# --- 2D График: Профиль температуры вдоль радиуса ---
ax1 = fig.add_subplot(2, 2, 1)
r_vals = np.linspace(0, R_cyl, 200)
# Берем t=0.01 вместо 0 для сглаживания скачка на границе
times = [0.01, 0.1, 0.5, 1.0, 3.0]

for t in times:
    ax1.plot(r_vals, u_cylinder(r_vals, t), lw=2, label=f't = {t}')

ax1.plot(r_vals, phi(r_vals), 'k--', lw=1.5, label='t = 0 (Нач. условие)')
ax1.set_title('Профиль температуры u(r, t)')
ax1.set_xlabel('Радиус r')
ax1.set_ylabel('Температура u')
ax1.grid(True, linestyle='--')
ax1.legend()

# --- 3D График 1: Поверхность над сечением цилиндра (t = 0.05) ---
r_grid = np.linspace(0, R_cyl, 50)
theta_grid = np.linspace(0, 2 * np.pi, 50)
R, Theta = np.meshgrid(r_grid, theta_grid)
X, Y = R * np.cos(Theta), R * np.sin(Theta)

ax2 = fig.add_subplot(2, 2, 2, projection='3d')
Z_0 = u_cylinder(R, 0.05)
surf1 = ax2.plot_surface(X, Y, Z_0, cmap='plasma', edgecolor='none')
ax2.set_title('Температурное поле в сечении (t = 0.05)')
ax2.set_xlabel('X');
ax2.set_ylabel('Y');
ax2.set_zlabel('u')

# --- 3D График 2: Поверхность над сечением цилиндра (t = 0.5) ---
ax3 = fig.add_subplot(2, 2, 3, projection='3d')
Z_1 = u_cylinder(R, 0.5)
surf2 = ax3.plot_surface(X, Y, Z_1, cmap='plasma', edgecolor='none')
ax3.set_title('Температурное поле в сечении (t = 0.5)')
ax3.set_xlabel('X');
ax3.set_ylabel('Y');
ax3.set_zlabel('u')

# --- 3D График 3: Эволюция u(r, t) в осях (r, t) ---
t_grid = np.linspace(0.01, 3.0, 50)
R_rt, T_rt = np.meshgrid(r_vals, t_grid)
Z_rt = u_cylinder(R_rt, T_rt)

ax4 = fig.add_subplot(2, 2, 4, projection='3d')
surf3 = ax4.plot_surface(R_rt, T_rt, Z_rt, cmap='viridis', edgecolor='none')
ax4.set_title('Эволюция температуры во времени u(r, t)')
ax4.set_xlabel('Радиус r')
ax4.set_ylabel('Время t')
ax4.set_zlabel('Температура u')

plt.tight_layout()
plt.show()