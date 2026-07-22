import numpy as np
import matplotlib.pyplot as plt
from scipy.integrate import solve_ivp

# Дифференциальное уравнение Вебера: d^2H/d(lambda)^2 + (a + lambda^2)H = 0
# Сведем к системе 1-го порядка: y1 = H, y2 = H'
# y1' = y2
# y2' = -(a + t^2) * y1
def weber_eq(t, y, a):
    return [y[1], -(a + t**2) * y[0]]

# Параметры (выбраны самостоятельно для наглядности)
a_val = 2.0
t_span = [0, 4]
t_eval = np.linspace(t_span[0], t_span[1], 400)

# Решаем для L(xi), a > 0
sol_L = solve_ivp(weber_eq, t_span, [1.0, 0.0], args=(a_val,), t_eval=t_eval)

# Решаем для M(zeta), здесь a берется с минусом: d^2M/d(zeta)^2 + (-a + zeta^2)M = 0
sol_M = solve_ivp(weber_eq, [-4, 4], [1.0, 0.0], args=(-a_val,), t_eval=np.linspace(-4, 4, 800))

# Построение графика L(xi)
plt.figure(figsize=(8, 5))
plt.plot(sol_L.t, sol_L.y[0], label=f'L(\\xi), a={a_val}', color='blue')
plt.title('График функции L(ξ) (решение уравнения Вебера)')
plt.xlabel('$\\lambda = \\sqrt{k}\\xi$')
plt.ylabel('L')
plt.grid(True)
plt.legend()
plt.savefig('L_plot.png', dpi=300)
plt.close()

# Построение графика M(zeta)
plt.figure(figsize=(8, 5))
plt.plot(sol_M.t, sol_M.y[0], label=f'M(\\zeta), a={-a_val}', color='red')
plt.title('График функции M(ζ) (решение уравнения Вебера)')
plt.xlabel('$\\lambda = \\sqrt{k}\\zeta$')
plt.ylabel('M')
plt.grid(True)
plt.legend()
plt.savefig('M_plot.png', dpi=300)
plt.close()

print("Графики L_plot.png и M_plot.png успешно созданы!")