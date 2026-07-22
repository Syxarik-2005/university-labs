import numpy as np
import matplotlib.pyplot as plt

# ==========================================
# ЗАДАНИЕ 1. Модель Ферхюльста (Вариант 3)
# ==========================================
t0_1, T_1 = 0, 12
y0_1 = 2
r_1 = 2.3
K_1 = 400
delta_1 = r_1 / K_1

N_1 = 120
h_1 = (T_1 - t0_1) / N_1
t_1 = np.linspace(t0_1, T_1, N_1+1)

# Точное решение
C_1 = (r_1 - delta_1 * y0_1) / (r_1 * y0_1)
y_exact_1 = r_1 / (delta_1 + C_1 * r_1 * np.exp(-r_1 * t_1))

# Приближенное решение (Метод Эйлера)
y_num_1 = np.zeros(N_1+1)
y_num_1[0] = y0_1
for i in range(N_1):
    y_num_1[i+1] = y_num_1[i] + h_1 * (r_1 * y_num_1[i] - delta_1 * y_num_1[i]**2)

# ==========================================
# ЗАДАНИЕ 2. Разнополая популяция (y' = r*y^2)
# ==========================================
y0_2 = 10
r_2 = -0.05
T_2 = 10
N_2 = 100
h_2 = T_2 / N_2
t_2 = np.linspace(0, T_2, N_2+1)

# Точное решение
y_exact_2 = y0_2 / (1 - y0_2 * r_2 * t_2)

# Приближенное решение
y_num_2 = np.zeros(N_2+1)
y_num_2[0] = y0_2
for i in range(N_2):
    y_num_2[i+1] = y_num_2[i] + h_2 * (r_2 * y_num_2[i]**2)

# Погрешности
abs_err_2 = np.abs(y_exact_2 - y_num_2)
rel_err_2 = abs_err_2 / np.abs(y_exact_2)

# ==========================================
# ЗАДАНИЕ 3. Модель с хищником
# ==========================================
R_3 = 1.0
K_3 = 500
B_3 = 1.5
P_3 = 40
A_3 = 50
y0_3 = 100
T_3 = 20
N_3 = 200
h_3 = T_3 / N_3
t_3 = np.linspace(0, T_3, N_3+1)

# Приближенное решение
y_num_3 = np.zeros(N_3+1)
y_num_3[0] = y0_3
for i in range(N_3):
    logistic_growth = R_3 * y_num_3[i] * (1 - y_num_3[i] / K_3)
    predation = B_3 * P_3 * (y_num_3[i]**2 / (A_3**2 + y_num_3[i]**2))
    y_num_3[i+1] = y_num_3[i] + h_3 * (logistic_growth - predation)


# ==========================================
# ПОСТРОЕНИЕ ГРАФИКОВ
# ==========================================
plt.figure(figsize=(15, 12))

# График 1: Модель Ферхюльста
plt.subplot(2, 2, 1)
plt.plot(t_1, y_exact_1, 'b-', label='Точное решение', linewidth=2)
plt.plot(t_1, y_num_1, 'ro--', label='Приближенное (Эйлер)', markersize=4)
plt.title('Задание 1: Модель Ферхюльста (Капровый жук)')
plt.xlabel('Время (месяцы)')
plt.ylabel('Численность')
plt.grid(True)
plt.legend()

# График 2: Разнополая популяция
plt.subplot(2, 2, 2)
plt.plot(t_2, y_exact_2, 'b-', label='Точное решение', linewidth=2)
plt.plot(t_2, y_num_2, 'go--', label='Приближенное (Эйлер)', markersize=4)
plt.title(f'Задание 2: Разнополая популяция (r={r_2})')
plt.xlabel('Время t')
plt.ylabel('Численность')
plt.grid(True)
plt.legend()

# График 3: Погрешности Задания 2
plt.subplot(2, 2, 3)
plt.plot(t_2, abs_err_2, 'k-', label='Абс. погрешность', linewidth=2)
plt.plot(t_2, rel_err_2, 'm--', label='Отн. погрешность', linewidth=2)
plt.title('Задание 2: Погрешности метода Эйлера')
plt.xlabel('Время t')
plt.ylabel('Величина ошибки')
plt.grid(True)
plt.legend()

# График 4: Модель с хищником
plt.subplot(2, 2, 4)
plt.plot(t_3, y_num_3, 'c-', linewidth=2, label='Численность жертв')
plt.axhline(K_3, color='k', linestyle='--', label=f'Емкость K={K_3}')
plt.title('Задание 3: Модель популяции при наличии хищника')
plt.xlabel('Время t')
plt.ylabel('Численность')
plt.grid(True)
plt.legend()

plt.tight_layout()
plt.show()