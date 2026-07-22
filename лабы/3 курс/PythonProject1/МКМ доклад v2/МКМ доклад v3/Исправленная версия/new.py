import numpy as np
import matplotlib.pyplot as plt
from scipy.special import pbdv
from mpl_toolkits.mplot3d import Axes3D

# Настройка шрифтов
plt.rcParams.update({'font.size': 14, 'font.family': 'serif'})

# ==========================================
# 1. Расчет функции M(zeta)
# ==========================================
zeta = np.linspace(-4, 4, 500)
nu_M = 4.0
M_vals, _ = pbdv(nu_M, zeta)

plt.figure(figsize=(10, 6))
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
# 2. Расчет функции L(xi)
# ==========================================
xi = np.linspace(0, 5, 500)
nu_L = 3.0
L_vals, _ = pbdv(nu_L, xi)

plt.figure(figsize=(10, 6))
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
# 3. ПОСТРОЕНИЕ 3D ПОВЕРХНОСТИ МЕМБРАНЫ
# ==========================================
# Создаем сетку в параболических координатах
xi_grid = np.linspace(0, 4, 100)
zeta_grid = np.linspace(-4, 4, 100)
Xi, Zeta = np.meshgrid(xi_grid, zeta_grid)

# Вычисляем функции для сетки
L_grid, _ = pbdv(nu_L, xi_grid)
M_grid, _ = pbdv(nu_M, zeta_grid)

# Форма мембраны z = L(xi) * M(zeta) (в момент времени t=0)
Z = np.outer(M_grid, L_grid)

# Переход в декартовы координаты для отрисовки
X = 0.5 * (Xi**2 - Zeta**2)
Y = Xi * Zeta

# Рисуем 3D
fig = plt.figure(figsize=(12, 8))
ax = fig.add_subplot(111, projection='3d')
surf = ax.plot_surface(X, Y, Z, cmap='viridis', edgecolor='none', alpha=0.9)

ax.set_title('Форма колебаний мембраны при $t=0$', fontsize=16)
ax.set_xlabel('Координата $x$')
ax.set_ylabel('Координата $y$')
ax.set_zlabel('Смещение $z$')
ax.view_init(elev=35, azim=-120)

plt.tight_layout()
plt.savefig('plot_surface.png', dpi=300)
plt.close()

print("Графики успешно сгенерированы!")