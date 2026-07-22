import numpy as np
import matplotlib.pyplot as plt
from scipy.special import pbdv

# Настройка шрифтов для академического вида графиков
plt.rcParams.update({'font.size': 14, 'font.family': 'serif'})

# 1. Построение графика для функции M(zeta)
zeta = np.linspace(-4, 4, 500)
nu_M = 4.0  # Порядок функции (выбран для наглядной осцилляции)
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

# 2. Построение графика для функции L(xi)
# Координата xi по условию задачи принимает неотрицательные значения
xi = np.linspace(0, 5, 500)
nu_L = 3.0  # Порядок функции (для ортогонального направления)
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

print("Графики успешно сгенерированы и сохранены как plot_L.png и plot_M.png")