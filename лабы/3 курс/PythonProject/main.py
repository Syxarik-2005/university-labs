import numpy as np
import matplotlib.pyplot as plt

# --- 1. ИСХОДНЫЕ ДАННЫЕ (ВАРИАНТ 3) ---
m_g = 330  # масса в граммах
L_cm = 100  # длина в см
f = 0.66  # коэффициент затухания
phi0 = np.pi / 5  # начальный угол (рад)
v0 = 1.0  # начальная скорость (рад/с)
t_end = 6.0  # время моделирования (с)

# Перевод в систему СИ
m = m_g / 1000.0  # кг (0.33)
L = L_cm / 100.0  # м (1.0)
g = 9.81

# --- 2. РАСЧЕТ КОНСТАНТ ---
k = g / L

# Параметры системы
delta = f / (2 * m)  # Коэффициент затухания delta
w0_sq = k / m  # Квадрат собственной частоты
w0 = np.sqrt(w0_sq)  # Собственная частота

# Проверка на подкоренное выражение (w0^2 - delta^2)
if w0_sq > delta ** 2:
    w = np.sqrt(w0_sq - delta ** 2)  # Частота затухающих колебаний
    print(f"Режим: Малое затухание (w0={w0:.3f} > delta={delta:.3f})")
else:
    print("Режим: Сильное или критическое затухание")
    w = 0  # Для данного варианта не актуально, но для универсальности

# Константы интегрирования (из Части 1)
C1 = phi0
C2 = (v0 + delta * C1) / w

# --- 3. ЧИСЛЕННОЕ РЕШЕНИЕ (МЕТОД ЭЙЛЕРА) ---
dt = 0.05  # Шаг времени (можно уменьшить для точности, например 0.01)
t_num = np.arange(0, t_end + dt, dt)
x_euler = np.zeros(len(t_num))
v_euler = np.zeros(len(t_num))

# Начальные условия
x_euler[0] = phi0
v_euler[0] = v0

# Цикл метода Эйлера
for i in range(len(t_num) - 1):
    # Вычисляем ускорение a = F/m
    accel = -(f / m) * v_euler[i] - (k / m) * x_euler[i]

    # Обновляем скорость и координаты
    v_euler[i + 1] = v_euler[i] + dt * accel
    x_euler[i + 1] = x_euler[i] + dt * v_euler[i]

# --- 4. ТОЧНОЕ РЕШЕНИЕ (ДЛЯ ГРАФИКА) ---
# Используем более мелкий шаг для плавности линии точного решения
t_exact = np.linspace(0, t_end, 1000)
x_exact = np.exp(-delta * t_exact) * (C1 * np.cos(w * t_exact) + C2 * np.sin(w * t_exact))

# Точное решение в точках численного расчета (для подсчета ошибки)
x_exact_at_points = np.exp(-delta * t_num) * (C1 * np.cos(w * t_num) + C2 * np.sin(w * t_num))
abs_error = np.abs(x_exact_at_points - x_euler)

# --- 5. ПОСТРОЕНИЕ ГРАФИКОВ ---
plt.figure(figsize=(12, 10))

# График 1: Сравнение решений
plt.subplot(2, 2, 1)
plt.plot(t_exact, x_exact, 'b-', linewidth=2, label='Точное решение')
plt.plot(t_num, x_euler, 'ro--', markersize=4, label='Метод Эйлера')
plt.title(f'Закон движения (m={m}кг, f={f})')
plt.xlabel('Время t, с')
plt.ylabel('Угол отклонения, рад')
plt.grid(True)
plt.legend()

# График 2: Фазовый портрет
plt.subplot(2, 2, 2)
plt.plot(x_euler, v_euler, 'g-', linewidth=1.5)
plt.plot(x_euler[0], v_euler[0], 'ko', label='Start')  # Точка старта
plt.plot(0, 0, 'rx', label='Равновесие')  # Центр
plt.title('Фазовый портрет (v от x)')
plt.xlabel('Координата x')
plt.ylabel('Скорость v')
plt.grid(True)
plt.legend()

# График 3: Абсолютная погрешность
plt.subplot(2, 2, 3)
plt.plot(t_num, abs_error, 'k-')
plt.title('Абсолютная погрешность')
plt.xlabel('Время t, с')
plt.ylabel('|x_exact - x_euler|')
plt.grid(True)

# Вывод параметров на экран (опционально для отчета)
plt.subplot(2, 2, 4)
plt.axis('off')
info_text = (
    f"Параметры варианта 3:\n"
    f"m = {m} кг\n"
    f"L = {L} м\n"
    f"f = {f}\n\n"
    f"Расчетные значения:\n"
    f"k = {k:.2f}\n"
    f"delta = {delta:.3f} c^-1\n"
    f"omega = {w:.3f} рад/с"
)
plt.text(0.1, 0.5, info_text, fontsize=12, bbox=dict(facecolor='white', alpha=0.5))

plt.tight_layout()
plt.show()