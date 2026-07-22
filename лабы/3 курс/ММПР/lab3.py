import numpy as np
import matplotlib.pyplot as plt

# ==========================================
# 1. ИСХОДНЫЕ ДАННЫЕ (ВАРИАНТ 3)
# ==========================================
m = 0.33        # масса, кг
L = 1.0         # длина, м
f = 0.66        # коэф. сопротивления
phi0 = np.pi/5  # начальный угол (рад)
v0 = 1.0        # начальная скорость (рад/с)
b = 6.0         # конечное время, с
g = 9.81        # ускорение свободного падения

print("="*60)
print("     ЛАБОРАТОРНАЯ РАБОТА №1: ВАРИАНТ 3")
print("="*60)
print(f"Исходные данные:")
print(f"  m = {m} кг")
print(f"  L = {L} м")
print(f"  f = {f} кг/с")
print(f"  phi0 = {phi0:.4f} рад ({np.degrees(phi0):.1f}°)")
print(f"  v0 = {v0} рад/с")

# ==========================================
# 2. ТЕОРЕТИЧЕСКИЙ РАСЧЕТ
# ==========================================
# Жесткость (для уравнения mx'' + fx' + kx = 0)
k = g / L * m  # Если брать уравнение mx'', то k = m*g/L
# Но в методичке часто сокращают на m сразу.
# Мы будем считать параметры alpha (delta) и omega0.

# Коэффициент затухания delta = f / (2m)
delta = f / (2 * m)

# Собственная частота w0 = sqrt(g/L)
w0 = np.sqrt(g / L)

print("-" * 60)
print("Расчет параметров:")
print(f"  Коэффициент затухания (delta) = {delta:.4f} c^-1")
print(f"  Собственная частота (omega0)  = {w0:.4f} рад/с")

# Проверка режима
if delta < w0:
    print(f"  Тип движения: ЗАТУХАЮЩИЕ КОЛЕБАНИЯ (delta < omega0)")
    w = np.sqrt(w0**2 - delta**2) # Частота колебаний
    print(f"  Частота колебаний (omega)     = {w:.4f} рад/с")
    print(f"  Период колебаний (T)          = {2*np.pi/w:.4f} с")
else:
    print("  Тип движения: АПЕРИОДИЧЕСКОЕ (ошибка для Варианта 3!)")
    w = 0

# ==========================================
# 3. ЗАДАЧА КОШИ (НАХОЖДЕНИЕ КОНСТАНТ)
# ==========================================
# x(t) = e^(-delta*t) * (C1*cos(wt) + C2*sin(wt))
# x(0) = C1
# v(0) = -delta*C1 + w*C2

C1 = phi0
C2 = (v0 + delta * C1) / w

print("-" * 60)
print("Константы интегрирования:")
print(f"  C1 = {C1:.4f}")
print(f"  C2 = {C2:.4f}")
print(f"  Уравнение движения:")
print(f"  x(t) = e^(-{delta:.2f}t) * ({C1:.3f}*cos({w:.2f}t) + {C2:.3f}*sin({w:.2f}t))")
print("="*60)

# ==========================================
# 4. ПОСТРОЕНИЕ ГРАФИКОВ
# ==========================================
t = np.linspace(0, b, 1000)

# Функция координаты x(t)
exponent = np.exp(-delta * t)
sin_part = np.sin(w * t)
cos_part = np.cos(w * t)
x = exponent * (C1 * cos_part + C2 * sin_part)

# Функция скорости v(t) - для фазового портрета
v = -delta * x + exponent * (-w * C1 * sin_part + w * C2 * cos_part)

# Настройка графиков
fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(14, 6))

# Левый график: x(t)
ax1.plot(t, x, 'b-', linewidth=2, label='Угол отклонения')
ax1.set_title('Закон движения маятника x(t)', fontsize=12, fontweight='bold')
ax1.set_xlabel('Время t, с', fontsize=11)
ax1.set_ylabel('Угол x, рад', fontsize=11)
ax1.grid(True, which='both', linestyle='--', alpha=0.7)
ax1.axhline(0, color='k', linewidth=0.8)
ax1.legend()

# Правый график: Фазовый портрет v(x)
ax2.plot(x, v, 'r-', linewidth=1.5)
ax2.plot(x[0], v[0], 'go', markersize=8, label='Старт (t=0)') # Начало
ax2.plot(0, 0, 'kx', markersize=8, label='Равновесие')        # Конец
ax2.set_title('Фазовый портрет v(x)', fontsize=12, fontweight='bold')
ax2.set_xlabel('Угол x, рад', fontsize=11)
ax2.set_ylabel('Скорость v, рад/с', fontsize=11)
ax2.grid(True, which='both', linestyle='--', alpha=0.7)
ax2.axhline(0, color='k', linewidth=0.8)
ax2.axvline(0, color='k', linewidth=0.8)
ax2.legend()

plt.suptitle(f'Моделирование гармонического осциллятора (Вариант 3)', fontsize=14)
plt.tight_layout()
plt.show()