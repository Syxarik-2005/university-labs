import numpy as np
import matplotlib.pyplot as plt
from matplotlib.animation import FuncAnimation

# ==========================================
# 1. ПАРАМЕТРЫ ВАРИАНТА 3
# ==========================================
m = 0.33  # масса, кг
L = 1.0  # длина, м
f = 0.66  # коэф. сопротивления
phi0 = np.pi / 5  # начальный угол (рад)
v0 = 1.0  # начальная скорость (рад/с)
t_max = 6.0  # время моделирования
g = 9.81  # ускорение св. падения

# ==========================================
# 2. РАСЧЕТ КОЭФФИЦИЕНТОВ (как в отчете)
# ==========================================
# Жесткость (по условию задачи/методички)
k = 9.81

# Коэффициент затухания и собственная частота
delta = f / (2 * m)  # delta = 1.0
w0 = np.sqrt(k / m)  # w0 approx 5.45

# Частота затухающих колебаний
# Т.к. delta < w0, это режим затухания
w = np.sqrt(w0 ** 2 - delta ** 2)  # w approx 5.36

# Константы интегрирования
C1 = phi0
C2 = (v0 + delta * C1) / w

print(f"Параметры запуска:")
print(f"delta = {delta:.4f}")
print(f"omega = {w:.4f}")
print(f"C1 = {C1:.4f}, C2 = {C2:.4f}")

# ==========================================
# 3. ПОДГОТОВКА ДАННЫХ
# ==========================================
# Создаем массив времени
frames = 600
t = np.linspace(0, t_max, frames)

# Вычисляем угол для каждого момента времени (наше точное решение)
# x(t) = e^(-delta*t) * (C1*cos(wt) + C2*sin(wt))
exponent = np.exp(-delta * t)
oscillation = C1 * np.cos(w * t) + C2 * np.sin(w * t)
phi = exponent * oscillation

# Перевод полярных координат в декартовы для рисования маятника
# x_pos = L * sin(phi)
# y_pos = -L * cos(phi) (т.к. маятник висит вниз)
x_pos = L * np.sin(phi)
y_pos = -L * np.cos(phi)

# ==========================================
# 4. НАСТРОЙКА АНИМАЦИИ
# ==========================================
fig = plt.figure(figsize=(12, 6))
fig.suptitle(f'Моделирование Варианта №3 (m={m}, f={f})', fontsize=14)

# --- Левый график: Визуализация маятника ---
ax1 = fig.add_subplot(121)
ax1.set_xlim(-L * 0.8, L * 0.8)  # Масштаб по ширине
ax1.set_ylim(-L * 1.2, 0.2)  # Масштаб по высоте
ax1.set_aspect('equal')
ax1.grid(True)
ax1.set_title("Визуализация движения")
ax1.set_xlabel("x (м)")
ax1.set_ylabel("y (м)")

# Рисуем точку подвеса (черный крестик)
ax1.plot(0, 0, 'kx', markersize=10)
# Линия маятника (стержень)
line, = ax1.plot([], [], 'o-', lw=3, color='black', markersize=8, markerfacecolor='blue')
# Траектория (след)
trace, = ax1.plot([], [], '-', lw=1, color='gray', alpha=0.5)

# --- Правый график: Закон движения x(t) ---
ax2 = fig.add_subplot(122)
ax2.set_xlim(0, t_max)
ax2.set_ylim(np.min(phi) * 1.1, np.max(phi) * 1.1)
ax2.grid(True)
ax2.set_title("График угла отклонения x(t)")
ax2.set_xlabel("Время t (с)")
ax2.set_ylabel("Угол x (рад)")

# Линия графика
graph_line, = ax2.plot([], [], 'b-', lw=2)
# Точка текущего времени на графике
point_on_graph, = ax2.plot([], [], 'ro')


# ==========================================
# 5. ФУНКЦИИ ОБНОВЛЕНИЯ
# ==========================================
def init():
    line.set_data([], [])
    trace.set_data([], [])
    graph_line.set_data([], [])
    point_on_graph.set_data([], [])
    return line, trace, graph_line, point_on_graph


def animate(i):
    # 1. Обновляем маятник
    # Линия идет от (0,0) до (x_pos[i], y_pos[i])
    line.set_data([0, x_pos[i]], [0, y_pos[i]])

    # Рисуем след (последние 50 кадров)
    start_trace = max(0, i - 50)
    trace.set_data(x_pos[start_trace:i], y_pos[start_trace:i])

    # 2. Обновляем график
    # Рисуем линию от начала до текущего момента
    graph_line.set_data(t[:i], phi[:i])
    # Рисуем красную точку на конце
    point_on_graph.set_data([t[i]], [phi[i]])

    return line, trace, graph_line, point_on_graph


# Запуск анимации
# interval=20 мс между кадрами (примерно 50 FPS)
ani = FuncAnimation(
    fig,
    animate,
    frames=len(t),
    init_func=init,
    interval=20,
    blit=True
)

plt.tight_layout()
plt.show()