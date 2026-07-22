import numpy as np
import matplotlib.pyplot as plt

# --- 1. ПАРАМЕТРЫ ВАРИАНТА 3 (Потенциал Морзе) ---
a = 0.0
b = 4.0
De = 2.0
xe = 1.0
gamma = 0.5
ua = 0.0
ub = 0.0


def q_func(x):
    return De * (1 - np.exp(-gamma * (x - xe))) ** 2


def f1_func(x):
    return -np.sin(x) ** 2


# --- 2. МЕТОД ПРОГОНКИ ---
def solve_schrodinger(N, f_function):
    h = (b - a) / N
    x = np.linspace(a, b, N + 1)

    alpha = np.zeros(N + 1)
    beta = np.zeros(N + 1)

    alpha[0] = 0.0
    beta[0] = 0.0

    for i in range(1, N):
        qi = q_func(x[i])
        fi = f_function(x[i])
        denom = (2 + h ** 2 * qi) - alpha[i - 1]
        alpha[i] = 1.0 / denom
        beta[i] = (h ** 2 * fi + beta[i - 1]) / denom

    u = np.zeros(N + 1)
    u[N] = ub

    for i in range(N - 1, -1, -1):
        u[i] = alpha[i] * u[i + 1] + beta[i]

    return x, u


# --- 3. ВЫЧИСЛЕНИЯ НА ТРЕХ СЕТКАХ ---
N1 = 100  # Шаг 2h
N2 = 200  # Шаг h (базовая точность)
N3 = 400  # Шаг h/2 (удвоенная точность)

x1, u1 = solve_schrodinger(N1, f1_func)
x2, u2 = solve_schrodinger(N2, f1_func)
x3, u3 = solve_schrodinger(N3, f1_func)

# --- 4. ОЦЕНКА ПОГРЕШНОСТИ ПО РУНГЕ ---
# Погрешность 1 (для сетки h): сравниваем N2 и N1
# Берем каждый 2-й узел из u2, чтобы координаты совпали с u1
err_h = np.abs(u2[::2] - u1) / 3.0

# Погрешность 2 (для сетки h/2): сравниваем N3 и N2
# Берем каждый 2-й узел из u3, чтобы координаты совпали с u2
err_h2 = np.abs(u3[::2] - u2) / 3.0

max_err_h = np.max(err_h)
max_err_h2 = np.max(err_h2)
ratio = max_err_h / max_err_h2  # Должно быть около 4

print(f"Макс. погрешность (шаг h): {max_err_h:.2e}")
print(f"Макс. погрешность (шаг h/2): {max_err_h2:.2e}")
print(f"Отношение погрешностей: {ratio:.2f} раз")

# --- 5. ПОСТРОЕНИЕ ГРАФИКОВ ---
plt.figure(figsize=(14, 10))

# График A: Потенциал
plt.subplot(2, 2, 1)
plt.plot(x3, q_func(x3), 'g-', linewidth=2)
plt.title(f'Потенциал Морзе (De={De}, xe={xe}, gamma={gamma})', fontsize=12)
plt.xlabel('x');
plt.ylabel('q(x)');
plt.grid(True)

# График B: Решение
plt.subplot(2, 2, 2)
plt.plot(x3, u3, 'b-', linewidth=2)
plt.title(r'Решение $u(x)$ при $f(x) = -\sin^2(x)$', fontsize=12)
plt.xlabel('x');
plt.ylabel('u(x)');
plt.grid(True)

# График C: Сравнение погрешностей
plt.subplot(2, 2, 3)
plt.plot(x1, err_h, 'm.-', label=f'Шаг $h$ (Max={max_err_h:.2e})')
plt.plot(x2, err_h2, 'c.-', label=f'Шаг $h/2$ (Max={max_err_h2:.2e})')
plt.title('Сравнение погрешностей по Рунге', fontsize=12)
plt.xlabel('x');
plt.ylabel('Абсолютная ошибка')
plt.legend();
plt.grid(True)

# График D: Отношение погрешностей (доказательство O(h^2))
plt.subplot(2, 2, 4)
# Чтобы поделить массивы разных размеров, возьмем общие точки (каждую вторую из err_h2)
plt.plot(x1, err_h / err_h2[::2], 'r-', linewidth=2)
plt.axhline(4, color='k', linestyle='--', label='Теоретический предел = 4')
plt.title('Во сколько раз уменьшилась ошибка?', fontsize=12)
plt.xlabel('x');
plt.ylabel('Отношение $\epsilon_h / \epsilon_{h/2}$')
plt.ylim(3.8, 4.2)
plt.legend();
plt.grid(True)

plt.tight_layout()
plt.show()