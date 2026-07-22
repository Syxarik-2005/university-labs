import numpy as np
import matplotlib.pyplot as plt
from scipy.integrate import solve_ivp

# ПАРАМЕТРЫ МОДЕЛИ SIR (ВАРИАНТ 3)
N = 1000         # Общая численность популяции
I0 = 1           # Начальное число инфицированных
R0_init = 0      # Начальное число выбывших
S0 = N - I0 - R0_init # Начальное число восприимчивых

beta = 0.255     # Интенсивность контактов (заражения)
gamma = 0.1      # Интенсивность выбывания (выздоровления/смерти)

# Базовое число репродукции
R_naught = beta / gamma

# Время моделирования (в днях)
t_span = (0, 160)
t_eval = np.linspace(t_span[0], t_span[1], 1000)

# СИСТЕМА ДИФФЕРЕНЦИАЛЬНЫХ УРАВНЕНИЙ
def sir_model(t, y):
    S, I, R = y
    dSdt = -beta * S * I / N
    dIdt = beta * S * I / N - gamma * I
    dRdt = gamma * I
    return [dSdt, dIdt, dRdt]

# Начальные условия
y0 = [S0, I0, R0_init]

# Численное решение
sol = solve_ivp(sir_model, t_span, y0, t_eval=t_eval)

S = sol.y[0]
I = sol.y[1]
R = sol.y[2]
t = sol.t

# Поиск максимума инфицированных (Пик эпидемии)
I_max_num = np.max(I)
t_max_num = t[np.argmax(I)]

# ПОСТРОЕНИЕ ГРАФИКОВ
plt.figure(figsize=(10, 6))

plt.plot(t, S, 'b-', linewidth=2.5, label='S (Уязвимые/Здоровые)')
plt.plot(t, I, 'r-', linewidth=2.5, label='I (Инфицированные)')
plt.plot(t, R, 'g-', linewidth=2.5, label='R (Выбывшие/Иммунные)')

# Отметка пика эпидемии
plt.plot(t_max_num, I_max_num, 'ko', markersize=6)
plt.annotate(f'Пик эпидемии:\nI_max ≈ {int(I_max_num)} чел.',
             xy=(t_max_num, I_max_num),
             xytext=(t_max_num + 5, I_max_num + 50),
             arrowprops=dict(facecolor='black', shrink=0.05, width=1, headwidth=6))

plt.title(f'Динамика эпидемии Коколицтли (Вариант 3)\n$N={N}$, $\\beta={beta}$, $\\gamma={gamma}$, $R_0={R_naught:.2f}$', fontsize=14)
plt.xlabel('Время (дни)', fontsize=12)
plt.ylabel('Численность людей', fontsize=12)
plt.grid(True, linestyle='--', alpha=0.7)
plt.legend(loc='center right', fontsize=11)

plt.tight_layout()
plt.show()

print(f"Базовое число репродукции (R0): {R_naught:.2f}")
print(f"Численный максимум инфицированных: {I_max_num:.1f} чел. на {t_max_num:.1f} день.")