import numpy as np
import matplotlib.pyplot as plt
from scipy.integrate import solve_ivp

# ==========================================
# ЗАДАНИЕ 1: Классическая модель Ланчестера
# ==========================================
A0 = 50.0  # Карфаген (в тысячах)
B0 = 87.0  # Рим (в тысячах)

# Коэффициенты (Карфаген в 2 раза эффективнее)
beta = 0.1  # Эффективность Рима
alpha = 0.2  # Эффективность Карфагена


# Точное решение Задания 1
def exact_A(t):
    return A0 * np.cosh(np.sqrt(alpha * beta) * t) - B0 * np.sqrt(beta / alpha) * np.sinh(np.sqrt(alpha * beta) * t)


def exact_B(t):
    return B0 * np.cosh(np.sqrt(alpha * beta) * t) - A0 * np.sqrt(alpha / beta) * np.sinh(np.sqrt(alpha * beta) * t)


t_exact = np.linspace(0, 10, 500)
A_val = exact_A(t_exact)
B_val = exact_B(t_exact)

# Обрезаем отрицательные значения (армия не может быть < 0)
A_val = np.maximum(0, A_val)
B_val = np.maximum(0, B_val)

# ==========================================
# ЗАДАНИЕ 2: Обобщенная модель (Численно)
# ==========================================
# Коэффициенты, симулирующие окружение римлян
a, c = 0.01, 0.05
e, g = 0.15, 0.40


def generalized_lanchester(t, y):
    A, B = y
    # Если армия уничтожена, ее численность не меняется
    if A <= 0:
        dAdt = 0
    else:
        dAdt = -a * A - c * B

    if B <= 0:
        dBdt = 0
    else:
        dBdt = -e * B - g * A

    return [dAdt, dBdt]


# Функция-событие для остановки интегратора, когда одна из армий гибнет
def stop_condition(t, y):
    return min(y[0], y[1])


stop_condition.terminal = True

sol = solve_ivp(generalized_lanchester, [0, 10], [A0, B0], dense_output=True, events=stop_condition)

t_num = np.linspace(0, sol.t[-1], 300)
y_num = sol.sol(t_num)

# ==========================================
# ПОСТРОЕНИЕ ГРАФИКОВ
# ==========================================
fig, axes = plt.subplots(1, 2, figsize=(14, 6))

# График 1
axes[0].plot(t_exact, A_val, 'r-', linewidth=2, label='Карфаген (A)')
axes[0].plot(t_exact, B_val, 'b-', linewidth=2, label='Рим (B)')
axes[0].set_title('Задание 1: Классическая модель (Квадратичный закон)', fontsize=12)
axes[0].set_xlabel('Время боя t')
axes[0].set_ylabel('Численность армии (тыс. чел)')
axes[0].grid(True)
axes[0].legend()
axes[0].annotate('Победа Рима\n(Математический прогноз)', xy=(6, 20), xytext=(2, 60),
                 arrowprops=dict(facecolor='black', shrink=0.05))

# График 2
axes[1].plot(t_num, y_num[0], 'r-', linewidth=2, label='Карфаген (A)')
axes[1].plot(t_num, y_num[1], 'b-', linewidth=2, label='Рим (B)')
axes[1].set_title('Задание 2: Обобщенная модель (Тактика окружения)', fontsize=12)
axes[1].set_xlabel('Время боя t')
axes[1].set_ylabel('Численность армии (тыс. чел)')
axes[1].grid(True)
axes[1].legend()
axes[1].annotate('Победа Карфагена\n(Исторический факт)', xy=(2.2, 10), xytext=(2.5, 50),
                 arrowprops=dict(facecolor='black', shrink=0.05))

plt.tight_layout()
plt.show()