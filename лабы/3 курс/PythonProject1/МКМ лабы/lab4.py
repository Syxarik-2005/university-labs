import numpy as np
import matplotlib.pyplot as plt
from scipy.integrate import solve_ivp

# ==========================================
# ПАРАМЕТРЫ СИСТЕМЫ (ВАРИАНТ 3)
# ==========================================
a = 0.56  # рождаемость зайцев
b = 0.03  # поедание зайцев
c = 0.38  # убыль койотов
p = 0.02  # воспроизводство койотов
tau = 0.00033  # логистическая поправка

# Начальные условия [зайцы, койоты]
ic1 = [179, 7]
ic2 = [91, 9]

# Время интегрирования
t_span = (0, 60)
t_eval = np.linspace(t_span[0], t_span[1], 3000)  # 3000 точек для плавности кривых

# Координаты классического равновесия
x_eq = c / p
y_eq = a / b


# ==========================================
# ЗАДАНИЕ 1: КЛАССИЧЕСКАЯ МОДЕЛЬ
# ==========================================
def lotka_volterra(t, z):
    x, y = z
    dxdt = a * x - b * x * y
    dydt = -c * y + p * x * y
    return [dxdt, dydt]


sol1_1 = solve_ivp(lotka_volterra, t_span, ic1, t_eval=t_eval)
sol1_2 = solve_ivp(lotka_volterra, t_span, ic2, t_eval=t_eval)


# ==========================================
# ЗАДАНИЕ 2: МОДЕЛЬ С ПОПРАВКОЙ (tau)
# ==========================================
def lotka_volterra_mod(t, z):
    x, y = z
    dxdt = (a - b * y) * x + tau * (x ** 2)
    dydt = (-c + p * x) * y + tau * (y ** 2)
    return [dxdt, dydt]


sol2_1 = solve_ivp(lotka_volterra_mod, t_span, ic1, t_eval=t_eval)
sol2_2 = solve_ivp(lotka_volterra_mod, t_span, ic2, t_eval=t_eval)


# ==========================================
# ФУНКЦИЯ ДЛЯ ПОСТРОЕНИЯ ГРАФИКОВ
# ==========================================
def plot_results(sol1, sol2, title, is_modified=False):
    fig, axes = plt.subplots(2, 2, figsize=(16, 10))
    fig.suptitle(title, fontsize=18)

    solutions = [sol1, sol2]
    conditions = [ic1, ic2]

    for i in range(2):
        sol = solutions[i]
        ic = conditions[i]
        num = i + 1

        # Временная динамика
        axes[0, i].plot(sol.t, sol.y[0], 'g-', linewidth=2, label='Зайцы (x)')
        axes[0, i].plot(sol.t, sol.y[1], 'r-', linewidth=2, label='Койоты (y)')
        axes[0, i].set_title(f'Временная динамика (Условие {num}: x={ic[0]}, y={ic[1]})')
        axes[0, i].set_xlabel('Время t')
        axes[0, i].set_ylabel('Численность популяций')
        axes[0, i].grid(True)
        axes[0, i].legend()

        # Фазовый портрет
        line_color = 'm-' if is_modified else 'b-'
        axes[1, i].plot(sol.y[0], sol.y[1], line_color, linewidth=2)
        axes[1, i].plot(ic[0], ic[1], 'ko', markersize=7, label='Старт')
        axes[1, i].plot(x_eq, y_eq, 'rX', markersize=10, label='Равновесие')
        axes[1, i].set_title(f'Фазовый портрет (Условие {num})')
        axes[1, i].set_xlabel('Численность зайцев (x)')
        axes[1, i].set_ylabel('Численность койотов (y)')
        axes[1, i].grid(True)
        axes[1, i].legend()

    plt.tight_layout()
    plt.show()


# Вызов функций отрисовки (появятся по очереди)
plot_results(sol1_1, sol1_2, 'Задание 1: Классическая модель Лотки-Вольтерры', is_modified=False)
plot_results(sol2_1, sol2_2, r'Задание 2: Модель с логистической поправкой ($\tau = 0.00033 > 0$)', is_modified=True)