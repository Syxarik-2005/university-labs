import numpy as np
import matplotlib.pyplot as plt
from scipy.special import pbdv
from mpl_toolkits.mplot3d import Axes3D

# Настройка шрифтов для академического вида графиков
plt.rcParams.update({'font.size': 12, 'font.family': 'serif'})

# ==========================================
# 1. Построение графика для функции M(zeta)
# ==========================================
zeta = np.linspace(-4, 4, 500)
nu_M = 4.0  # Порядок функции
M_vals, _ = pbdv(nu_M, zeta)

plt.figure(figsize=(8, 5))
plt.plot(zeta, M_vals, 'b-', lw=2.5, label=r'$D_{\nu}(\zeta)$')
plt.title(f'Собственная функция $M(\zeta)$ при $\\nu={nu_M}$')
plt.xlabel(r'Координата $\zeta$')
plt.ylabel(r'Амплитуда $M(\zeta)$')
plt.grid(True, linestyle='--', alpha=0.7)
plt.axhline(0, color='black', lw=1.5)
plt.legend()
plt.tight_layout()
plt.savefig('plot_M.png', dpi=300)
plt.close()

# ==========================================
# 2. Построение графика для функции L(xi)
# ==========================================
xi = np.linspace(0, 5, 500)
nu_L = 3.0  # Порядок функции
L_vals, _ = pbdv(nu_L, xi)

plt.figure(figsize=(8, 5))
plt.plot(xi, L_vals, 'r-', lw=2.5, label=r'$D_{\nu}(\xi)$')
plt.title(f'Собственная функция $L(\\xi)$ при $\\nu={nu_L}$')
plt.xlabel(r'Координата $\xi$')
plt.ylabel(r'Амплитуда $L(\xi)$')
plt.grid(True, linestyle='--', alpha=0.7)
plt.axhline(0, color='black', lw=1.5)
plt.legend()
plt.tight_layout()
plt.savefig('plot_L.png', dpi=300)
plt.close()

# ==========================================
# 3. ПОСТРОЕНИЕ 3D ПОВЕРХНОСТИ (НЕСКОЛЬКО ЗНАЧЕНИЙ t)
# ==========================================
xi_grid = np.linspace(0, 4, 100)
zeta_grid = np.linspace(-4, 4, 100)
Xi, Zeta = np.meshgrid(xi_grid, zeta_grid)

L_grid, _ = pbdv(nu_L, xi_grid)
M_grid, _ = pbdv(nu_M, zeta_grid)

# Пространственная часть базовой моды
Z_space = np.outer(M_grid, L_grid)

# Переход в декартовы координаты
X = 0.5 * (Xi ** 2 - Zeta ** 2)
Y = Xi * Zeta

# Задаем параметры времени (условная частота w=1, период T=2*pi)
omega = 1.0
T_period = 2 * np.pi
t_values = [0, T_period / 4, T_period / 2]
t_labels = [r'$t = 0$', r'$t = T/4$', r'$t = T/2$']

# Создаем широкую фигуру с тремя подграфиками
fig = plt.figure(figsize=(18, 6))
fig.suptitle('Динамика колебаний параболической мембраны', fontsize=16)

# Находим максимальную амплитуду для фиксации оси Z
z_max = np.max(np.abs(Z_space))

for idx, (t, lbl) in enumerate(zip(t_values, t_labels)):
    # Временная эволюция стоячей волны
    Z = Z_space * np.cos(omega * t)

    ax = fig.add_subplot(1, 3, idx + 1, projection='3d')
    surf = ax.plot_surface(X, Y, Z, cmap='viridis', edgecolor='none', alpha=0.9)

    # Жестко фиксируем ось Z, чтобы было видно реальное движение вверх-вниз
    ax.set_zlim(-z_max, z_max)

    ax.set_title(lbl, fontsize=14)
    ax.set_xlabel('Координата $x$')
    ax.set_ylabel('Координата $y$')
    ax.set_zlabel('Смещение $z$')
    ax.view_init(elev=35, azim=-120)

plt.tight_layout()
plt.savefig('plot_surface.png', dpi=300)
plt.close()

print("Графики успешно сгенерированы!")