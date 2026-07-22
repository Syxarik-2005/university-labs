import tkinter as tk
from tkinter import ttk, messagebox
import numpy as np
import matplotlib.pyplot as plt
from matplotlib.backends.backend_tkagg import FigureCanvasTkAgg


class FuzzyLRNumber:
    def __init__(self, m, alpha, beta):
        self.m = m
        self.alpha = alpha
        self.beta = beta

    def get_y(self, x):
        y = np.zeros_like(x)
        l_mask = (x >= self.m - self.alpha) & (x <= self.m)
        if self.alpha > 0:
            y[l_mask] = (x[l_mask] - (self.m - self.alpha)) / self.alpha
        else:
            y[x == self.m] = 1.0

        r_mask = (x > self.m) & (x <= self.m + self.beta)
        if self.beta > 0:
            y[r_mask] = ((self.m + self.beta) - x[r_mask]) / self.beta
        else:
            y[x == self.m] = 1.0
        return y


class FuzzyQualityCalculator(tk.Tk):
    def __init__(self):
        super().__init__()
        self.title("Нечеткий калькулятор: Оценка качества продукта (L-R тип)")
        self.geometry("950x650")

        style = ttk.Style()
        style.theme_use('clam')

        input_frame = ttk.Frame(self, padding="10")
        input_frame.pack(side=tk.LEFT, fill=tk.Y)

        ttk.Label(input_frame, text="КРИТЕРИЙ A: Надежность (баллы)", font=('Helvetica', 10, 'bold')).pack(anchor=tk.W,
                                                                                                           pady=(0, 5))
        self.a_m = self.create_input(input_frame, "Мода (ожидание):", "80")
        self.a_alpha = self.create_input(input_frame, "Риск спада (alpha):", "10")
        self.a_beta = self.create_input(input_frame, "Шанс роста (beta):", "10")

        ttk.Label(input_frame, text="КРИТЕРИЙ B: Удобство (UI/UX)", font=('Helvetica', 10, 'bold')).pack(anchor=tk.W,
                                                                                                         pady=(20, 5))
        self.b_m = self.create_input(input_frame, "Мода (ожидание):", "70")
        self.b_alpha = self.create_input(input_frame, "Риск спада (gamma):", "15")
        self.b_beta = self.create_input(input_frame, "Шанс роста (delta):", "20")

        ttk.Label(input_frame, text="ОПЕРАЦИИ", font=('Helvetica', 10, 'bold')).pack(anchor=tk.W, pady=(30, 5))

        ttk.Button(input_frame, text="Сложение (Интегральная оценка)", command=self.op_add).pack(fill=tk.X, pady=2)
        ttk.Button(input_frame, text="Вычитание (Разрыв в качестве A-B)", command=self.op_sub).pack(fill=tk.X, pady=2)
        ttk.Button(input_frame, text="Умножение (Мультипликативный индекс)", command=self.op_mul).pack(fill=tk.X,
                                                                                                       pady=2)
        ttk.Button(input_frame, text="Нечеткий Максимум (Сильнейшая сторона)", command=self.op_max).pack(fill=tk.X,
                                                                                                         pady=2)

        self.result_label = ttk.Label(input_frame, text="", foreground="blue", justify=tk.LEFT)
        self.result_label.pack(anchor=tk.W, pady=20)

        self.plot_frame = ttk.Frame(self)
        self.plot_frame.pack(side=tk.RIGHT, fill=tk.BOTH, expand=True)

        self.fig, self.ax = plt.subplots(figsize=(6, 5), dpi=100)
        self.canvas = FigureCanvasTkAgg(self.fig, master=self.plot_frame)
        self.canvas.get_tk_widget().pack(fill=tk.BOTH, expand=True)

        self.draw_initial()

    def create_input(self, parent, label_text, default_val):
        frame = ttk.Frame(parent)
        frame.pack(fill=tk.X, pady=2)
        ttk.Label(frame, text=label_text, width=20).pack(side=tk.LEFT)
        entry = ttk.Entry(frame, width=10)
        entry.insert(0, default_val)
        entry.pack(side=tk.RIGHT)
        return entry

    def get_numbers(self):
        try:
            A = FuzzyLRNumber(float(self.a_m.get()), float(self.a_alpha.get()), float(self.a_beta.get()))
            B = FuzzyLRNumber(float(self.b_m.get()), float(self.b_alpha.get()), float(self.b_beta.get()))
            return A, B
        except ValueError:
            messagebox.showerror("Ошибка", "Введите корректные числа.")
            return None, None

    def plot_graphs(self, A, B, C, title, op_name, is_max=False):
        self.ax.clear()

        # ИСПРАВЛЕННЫЙ МАСШТАБ (Ось X адаптируется идеально)
        if is_max:
            min_x = min(A.m - A.alpha, B.m - B.alpha) - 10
            max_x = max(A.m + A.beta, B.m + B.beta) + 10
        else:
            min_x = min(A.m - A.alpha, B.m - B.alpha, C.m - C.alpha) - 10
            max_x = max(A.m + A.beta, B.m + B.beta, C.m + C.beta) + 10

        x = np.linspace(min_x, max_x, 1000)

        self.ax.plot(x, A.get_y(x), '--', label='A (Надежность)', color='gray')
        self.ax.plot(x, B.get_y(x), '-.', label='B (Удобство)', color='orange')

        if is_max:
            y_c = np.maximum(A.get_y(x), B.get_y(x))
            self.ax.plot(x, y_c, '-', label='C (Результат Max)', color='red', linewidth=2)
            res_text = f"Результат: Максимальная огибающая качеств"
        else:
            self.ax.plot(x, C.get_y(x), '-', label=f'C ({op_name})', color='green', linewidth=2)
            self.ax.fill_between(x, C.get_y(x), alpha=0.2, color='green')
            res_text = f"Результат C = ({C.m:.1f}, {C.alpha:.1f}, {C.beta:.1f})"

        self.ax.set_title(title)
        self.ax.set_xlabel("Оценка качества (баллы)")
        self.ax.set_ylabel("Степень уверенности (Принадлежность)")
        self.ax.grid(True, linestyle=':', alpha=0.6)
        self.ax.legend()

        self.fig.tight_layout()
        self.canvas.draw()
        self.result_label.config(text=res_text)

    def draw_initial(self):
        A, B = self.get_numbers()
        if A and B:
            self.plot_graphs(A, B, A, "Исходные оценки качества продукта", "", is_max=True)

    def op_add(self):
        A, B = self.get_numbers()
        if not A: return
        C = FuzzyLRNumber(A.m + B.m, A.alpha + B.alpha, A.beta + B.beta)
        self.plot_graphs(A, B, C, "Сложение (Интегральная оценка из 200 баллов)", "A + B")

    def op_sub(self):
        A, B = self.get_numbers()
        if not A: return
        C = FuzzyLRNumber(A.m - B.m, A.alpha + B.beta, A.beta + B.alpha)
        self.plot_graphs(A, B, C, "Вычитание (Дисбаланс: Насколько A лучше B)", "A - B")

    def op_mul(self):
        A, B = self.get_numbers()
        if not A: return
        if A.m < 0 or B.m < 0: return
        C = FuzzyLRNumber(A.m * B.m, A.m * B.alpha + B.m * A.alpha, A.m * B.beta + B.m * A.beta)
        self.plot_graphs(A, B, C, "Умножение (Мультипликативный индекс качества)", "A * B")

    def op_max(self):
        A, B = self.get_numbers()
        if not A: return
        self.plot_graphs(A, B, A, "Нечеткий максимум (Выделение сильнейшей стороны)", "", is_max=True)


if __name__ == "__main__":
    app = FuzzyQualityCalculator()
    app.mainloop()