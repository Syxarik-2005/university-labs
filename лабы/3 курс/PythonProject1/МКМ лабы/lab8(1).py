import numpy as np
import matplotlib.pyplot as plt

# --- Задание 1: Формула Даламбера ---
def g(x):
    """Начальное отклонение"""
    return np.where((x >= -1) & (x <= 1), 1 - x**2, 0.0)

def H_0(x):
    """Первообразная начальной скорости"""
    res = np.zeros_like(x)
    mask_mid = (x >= -1) & (x <= 1)
    mask_right = x > 1
    mask_left = x < -1
    res[mask_mid] = 2 * x[mask_mid]**2
    res[mask_right] = 2.0
    res[mask_left] = 2.0
    return res

def u_cauchy(x, t):
    """Полное решение по Даламберу"""
    term1 = (g(x - t) + g(x + t)) / 2.0
    term2 = (H_0(x + t) - H_0(x - t)) / 2.0
    term3 = t**3  # Влияние внешней силы f = 6t
    return term1 + term2 + term3

# Построение графиков для 4 моментов времени
x_vals = np.linspace(-5, 5, 1000)
times =[0.0, 0.5, 1.0, 1.5]

fig, axes = plt.subplots(2, 2, figsize=(12, 8))
fig.suptitle('Задание 1: Вынужденные колебания бесконечной струны (Формула Даламбера)', fontsize=14)

for i, ax in enumerate(axes.flat):
    t = times[i]
    u_vals = u_cauchy(x_vals, t)
    ax.plot(x_vals, u_vals, 'b-', lw=2)
    ax.set_title(f'Профиль струны в момент t = {t}')
    ax.set_xlabel('x')
    ax.set_ylabel('u(x, t)')
    ax.grid(True)

plt.tight_layout()
plt.show()