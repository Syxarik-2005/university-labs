import numpy as np
import matplotlib.pyplot as plt


# --- Задание 2: Метод Фурье (Смешанная задача) ---
def u_fourier(x, t, terms=50):
    # Первый член ряда (n = 1)
    mu1 = np.pi / 2.0
    A1 = 1.0
    B1 = 16.0 / (np.pi ** 2) - 2.0 / np.pi

    u = (A1 * np.cos(mu1 * t) + B1 * np.sin(mu1 * t)) * np.sin(mu1 * x)

    # Последующие члены (n = 2, 3, ... terms)
    for n in range(2, terms + 1):
        mu_n = np.pi * (2 * n - 1) / 2.0
        B_n = 16.0 / (np.pi ** 2 * (2 * n - 1) ** 2)
        u += B_n * np.sin(mu_n * t) * np.sin(mu_n * x)

    return u


# Построение графиков для 4 моментов времени
x_vals = np.linspace(0, 1, 500)
times = [0.0, 0.5, 1.0, 1.5]

fig, axes = plt.subplots(2, 2, figsize=(12, 8))
fig.suptitle('Задание 2: Свободные колебания конечной струны (Метод Фурье)', fontsize=14)

for i, ax in enumerate(axes.flat):
    t = times[i]
    ax.plot(x_vals, u_fourier(x_vals, t), 'r-', lw=2.5)
    ax.set_title(f'Профиль струны в момент t = {t}')
    ax.set_xlabel('x')
    ax.set_ylabel('u(x, t)')
    ax.grid(True)
    ax.set_xlim(0, 1)

plt.tight_layout()
plt.show()