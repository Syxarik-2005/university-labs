import tkinter as tk
from tkinter import ttk
import numpy as np
import matplotlib.pyplot as plt
from matplotlib.backends.backend_tkagg import FigureCanvasTkAgg


def trapmf(x, a, b, c, d):
    """Трапециевидная функция принадлежности (если b=c, получается треугольник)"""
    y = np.zeros_like(x)

    # Левый скат
    mask1 = (x > a) & (x < b)
    if b != a:
        y[mask1] = (x[mask1] - a) / (b - a)

    # Плато (ядро)
    mask2 = (x >= b) & (x <= c)
    y[mask2] = 1.0

    # Правый скат
    mask3 = (x > c) & (x < d)
    if d != c:
        y[mask3] = (d - x[mask3]) / (d - c)

    return y


class FuzzySetsApp(tk.Tk):
    def __init__(self):
        super().__init__()
        self.title("Нечеткая логика: Выбор недвижимости")
        self.geometry("950x650")

        style = ttk.Style()
        style.theme_use('clam')

        self.x = np.linspace(0, 100, 1000)  # Универсум (шкала оценки от 0 до 100)

        # --- ЛЕВАЯ ПАНЕЛЬ (ВВОД ДАННЫХ) ---
        input_frame = ttk.Frame(self, padding="10")
        input_frame.pack(side=tk.LEFT, fill=tk.Y)

        ttk.Label(input_frame, text="МНОЖЕСТВО A: «Дешевая квартира»", font=('Helvetica', 10, 'bold')).pack(anchor=tk.W,
                                                                                                            pady=(0, 5))
        self.a_a = self.create_input(input_frame, "Точка a (начало):", "0")
        self.a_b = self.create_input(input_frame, "Точка b (ядро старт):", "0")
        self.a_c = self.create_input(input_frame, "Точка c (ядро конец):", "30")
        self.a_d = self.create_input(input_frame, "Точка d (конец):", "60")

        ttk.Label(input_frame, text="МНОЖЕСТВО B: «Близко к метро»", font=('Helvetica', 10, 'bold')).pack(anchor=tk.W,
                                                                                                          pady=(20, 5))
        self.b_a = self.create_input(input_frame, "Точка a (начало):", "10")
        self.b_b = self.create_input(input_frame, "Точка b (ядро старт):", "30")
        self.b_c = self.create_input(input_frame, "Точка c (ядро конец):", "50")
        self.b_d = self.create_input(input_frame, "Точка d (конец):", "80")

        ttk.Label(input_frame, text="ЛОГИЧЕСКИЕ ОПЕРАЦИИ", font=('Helvetica', 10, 'bold')).pack(anchor=tk.W,
                                                                                                pady=(30, 5))

        ttk.Button(input_frame, text="Пересечение (A AND B)", command=self.op_and).pack(fill=tk.X, pady=2)
        ttk.Button(input_frame, text="Объединение (A OR B)", command=self.op_or).pack(fill=tk.X, pady=2)
        ttk.Button(input_frame, text="Дополнение (NOT A)", command=self.op_not).pack(fill=tk.X, pady=2)
        ttk.Button(input_frame, text="Концентрация (ОЧЕНЬ A)", command=self.op_con).pack(fill=tk.X, pady=2)
        ttk.Button(input_frame, text="Растяжение (БОЛЕЕ-МЕНЕЕ A)", command=self.op_dil).pack(fill=tk.X, pady=2)

        # Инфо-панель
        self.info_label = ttk.Label(input_frame, text="Универсум: Оценка от 0 до 100", foreground="gray",
                                    justify=tk.LEFT)
        self.info_label.pack(anchor=tk.W, pady=20)

        # --- ПРАВАЯ ПАНЕЛЬ (ГРАФИКИ) ---
        self.plot_frame = ttk.Frame(self)
        self.plot_frame.pack(side=tk.RIGHT, fill=tk.BOTH, expand=True)

        self.fig, self.ax = plt.subplots(figsize=(6, 5), dpi=100)
        self.canvas = FigureCanvasTkAgg(self.fig, master=self.plot_frame)
        self.canvas.get_tk_widget().pack(fill=tk.BOTH, expand=True)

        self.op_and()  # Рисуем первый график по умолчанию

    def create_input(self, parent, label_text, default_val):
        frame = ttk.Frame(parent)
        frame.pack(fill=tk.X, pady=2)
        ttk.Label(frame, text=label_text, width=20).pack(side=tk.LEFT)
        entry = ttk.Entry(frame, width=8)
        entry.insert(0, default_val)
        entry.pack(side=tk.RIGHT)
        return entry

    def get_fuzzy_sets(self):
        try:
            A_params = [float(self.a_a.get()), float(self.a_b.get()), float(self.a_c.get()), float(self.a_d.get())]
            B_params = [float(self.b_a.get()), float(self.b_b.get()), float(self.b_c.get()), float(self.b_d.get())]
            y_A = trapmf(self.x, *A_params)
            y_B = trapmf(self.x, *B_params)
            return y_A, y_B
        except ValueError:
            return None, None

    def update_plot(self, y_A, y_B, y_res, title, show_B=True):
        self.ax.clear()

        # Рисуем базовые множества
        self.ax.plot(self.x, y_A, '--', label='A: «Дешевая»', color='gray', linewidth=1.5)
        if show_B:
            self.ax.plot(self.x, y_B, '-.', label='B: «Близко к метро»', color='orange', linewidth=1.5)

        # Рисуем итоговое множество
        self.ax.plot(self.x, y_res, '-', label='Итоговое множество', color='red', linewidth=3)
        self.ax.fill_between(self.x, y_res, alpha=0.2, color='red')

        self.ax.set_title(title, fontsize=12, fontweight='bold')
        self.ax.set_xlabel("Универсальная шкала оценки (0 - 100)")
        self.ax.set_ylabel("Степень принадлежности, \u03BC(x)")
        self.ax.set_ylim(-0.05, 1.1)
        self.ax.grid(True, linestyle=':', alpha=0.7)
        self.ax.legend(loc='upper right')

        self.fig.tight_layout()
        self.canvas.draw()

    def op_and(self):
        y_A, y_B = self.get_fuzzy_sets()
        if y_A is not None:
            y_res = np.minimum(y_A, y_B)
            self.update_plot(y_A, y_B, y_res, "Пересечение: min(A, B)\n(Дешевая И близко к метро)")

    def op_or(self):
        y_A, y_B = self.get_fuzzy_sets()
        if y_A is not None:
            y_res = np.maximum(y_A, y_B)
            self.update_plot(y_A, y_B, y_res, "Объединение: max(A, B)\n(Дешевая ИЛИ близко к метро)")

    def op_not(self):
        y_A, y_B = self.get_fuzzy_sets()
        if y_A is not None:
            y_res = 1.0 - y_A
            self.update_plot(y_A, y_B, y_res, "Дополнение: 1 - A\n(НЕ дешевая квартира)", show_B=False)

    def op_con(self):
        y_A, y_B = self.get_fuzzy_sets()
        if y_A is not None:
            y_res = y_A ** 2
            self.update_plot(y_A, y_B, y_res, "Концентрация: A^2\n(ОЧЕНЬ дешевая квартира)", show_B=False)

    def op_dil(self):
        y_A, y_B = self.get_fuzzy_sets()
        if y_A is not None:
            y_res = np.sqrt(y_A)
            self.update_plot(y_A, y_B, y_res, "Растяжение: A^0.5\n(БОЛЕЕ ИЛИ МЕНЕЕ дешевая квартира)", show_B=False)


if __name__ == "__main__":
    app = FuzzySetsApp()
    app.mainloop()