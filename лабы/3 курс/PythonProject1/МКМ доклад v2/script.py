import numpy as np
import matplotlib.pyplot as plt
from scipy.special import pbdv

# Настройки для красивых графиков
plt.rcParams.update({'font.size': 14, 'font.family': 'serif'})

# Параметры (выбираем произвольные a и k для демонстрации)
a_param = 2.5
k_param = 1.0

# 1. Решение для M(zeta): d^2M/d(zeta)^2 + k(-a + k*zeta^2)M = 0
# Сводится к D_nu(z), где z = zeta * sqrt(2k) * exp(i*pi/4) - комплексный аргумент.
# Для визуализации вещественных решений в физике используют функции W(a, x).
# В Python проще всего визуализировать осциллирующий характер через D_nu с вещественными параметрами.
# Уравнение M''(x) + (E - x^2/4)M = 0 решается через pbdv.
# Приведем к виду: M''(zeta) + (k^2*zeta^2 - a*k)M = 0

zeta = np.linspace(-3, 3, 400)
# Чтобы показать качественное поведение (осцилляции внутри параболы и затухание снаружи),
# вычислим D_nu(zeta) для некоторого nu.
nu = 3.0 # Отвечает за количество узлов
M_vals, _ = pbdv(nu, zeta)

plt.figure(figsize=(8, 5))
plt.plot(zeta, M_vals, 'b-', lw=2)
plt.title(f'Функция $M(\zeta)$ (через $D_\\nu(\zeta)$ при $\\nu={nu}$)')
plt.xlabel(r'$\zeta$')
plt.ylabel(r'$M(\zeta)$')
plt.grid(True, linestyle='--', alpha=0.7)
plt.axhline(0, color='black', lw=1)
plt.tight_layout()
plt.savefig('plot_M.png', dpi=300)
plt.close()

# 2. Решение для L(xi): d^2L/d(xi)^2 + k(a + k*xi^2)L = 0
xi = np.linspace(0, 4, 400) # xi > 0 по условию задачи
nu_L = 2.0
# Поскольку знак при xi^2 другой, функция ведет себя иначе (экспоненциальный рост/спад
# сменяется осцилляциями при переходе через точку поворота).
# Визуализируем базисную функцию D_nu
L_vals, _ = pbdv(nu_L, xi)

plt.figure(figsize=(8, 5))
plt.plot(xi, L_vals, 'r-', lw=2)
plt.title(f'Функция $L(\\xi)$ (через $D_\\nu(\\xi)$ при $\\nu={nu_L}$)')
plt.xlabel(r'$\xi$')
plt.ylabel(r'$L(\xi)$')
plt.grid(True, linestyle='--', alpha=0.7)
plt.axhline(0, color='black', lw=1)
plt.tight_layout()
plt.savefig('plot_L.png', dpi=300)
plt.close()

print("Графики успешно сохранены как plot_L.png и plot_M.png")