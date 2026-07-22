# Реализация МАИ (метод анализа иерархий, Т. Саати)
# Задача: выбор компании для стажировки (Яндекс, VK, Сбер)

import numpy as np

# Таблица индексов случайной согласованности R (из лекций)
R_TABLE = {1: 0.0, 2: 0.0, 3: 0.58, 4: 0.90, 5: 1.12,
           6: 1.24, 7: 1.32, 8: 1.41, 9: 1.45, 10: 1.49}


def compute_weights(matrix):
    # Вычисляем f_i = M-корень из произведения строки (геом. среднее)
    # Затем нормируем: f~_i = f_i / f_Sigma
    A = np.array(matrix, dtype=float)
    n = A.shape[0]
    f = np.prod(A, axis=1) ** (1.0 / n)
    f_sum = f.sum()
    return f, f_sum, f / f_sum   # f, f_Sigma, f~


def lambda_max(matrix, f_norm):
    # lambda_max по формуле из конспекта:
    # суммируем столбцы, потом берём взвешенную сумму с f~
    A = np.array(matrix, dtype=float)
    col_sums = A.sum(axis=0)
    lam = float(np.sum(col_sums * f_norm)) # матричное умножение для проверки согласованности
    return lam, col_sums


def consistency(matrix, f_norm):
    # Считаем ИС и ОС для проверки согласованности матрицы
    # ИС = (lambda_max - n) / (n - 1)
    # ОС = ИС / R  --  если ОС <= 0.1, матрица согласована
    n = np.array(matrix).shape[0]
    lam, _ = lambda_max(matrix, f_norm)
    ic = (lam - n) / (n - 1) if n > 2 else 0.0
    oc = ic / R_TABLE[n] if R_TABLE[n] > 0 else 0.0
    return lam, ic, oc


def print_block(title, matrix, labels):
    f, f_sum, f_norm = compute_weights(matrix)
    lam, ic, oc = consistency(matrix, f_norm)
    print(f"\n{title}")
    for lbl, fi, fn in zip(labels, f, f_norm):
        print(f"  {lbl:<12s}  f_i={fi:.4f}   f~_i={fn:.4f}")
    print(f"  f_Sigma={f_sum:.4f}  lambda_max={lam:.4f}  ИС={ic:.4f}  ОС={oc:.4f}",
          "-> согласовано" if oc <= 0.1 else "-> НЕ согласовано!")
    return f_norm


def main():
    crit = ["K1 Оплата", "K2 Карьера", "K3 Технологии", "K4 Гибкость"]
    alt = ["Яндекс", "VK", "Сбер"]

    # Матрица F — сравниваем критерии относительно цели
    F = [
        [1,   3,   2,   5], # Строка 1: Оплата
        [1/3, 1,   1/2, 3], # Строка 2: Карьера
        [1/2, 2,   1,   4], # Строка 3: Технологии
        [1/5, 1/3, 1/4, 1], # Строка 4: Гибкость
    ]
    f_tilde = print_block("Матрица F (критерии)", F, crit)

    # Матрицы A^m — сравниваем альтернативы по каждому критерию
    A = {
        "K1 Оплата":     [[1, 2, 1],   [1/2, 1, 1/2], [1, 2, 1]],
        "K2 Карьера":    [[1, 2, 3],   [1/2, 1, 2],   [1/3, 1/2, 1]],
        "K3 Технологии": [[1, 2, 4],   [1/2, 1, 2],   [1/4, 1/2, 1]],
        "K4 Гибкость":   [[1, 1/2, 2], [2, 1, 4],     [1/2, 1/4, 1]],
    }

    v_tilde = {}
    for k in crit:
        v_tilde[k] = print_block(f"Матрица A^m для критерия «{k}»", A[k], alt)

    # Считаем интегральную оценку U(a_i) = сумма(v~_i^m * f~_m)
    U = np.zeros(len(alt))
    for i, k in enumerate(crit):
        U += f_tilde[i] * v_tilde[k]

    print("\nИнтегральная оценка U(a_i):")
    for rank, idx in enumerate(np.argsort(-U), 1):
        print(f"  {rank}) U({alt[idx]}) = {U[idx]:.4f}")
    print(f"  Сумма: {U.sum():.4f}")
    print(f"\n  a* = {alt[np.argmax(U)]}")


if __name__ == "__main__":
    main()