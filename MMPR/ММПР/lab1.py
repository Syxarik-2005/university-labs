import itertools

# --- ШАГ 1: Инициализация переменных и функций выбора ---

print("Инициализация переменных.")
print("Эти значения будут использоваться как уникальные элементы в наших множествах.")

# Пользователь вводит значения для x, y, z. Это могут быть любые строки или цифры.
# Главное, чтобы они были уникальными.
x = input("Введите значение для 'x' (например, 1 или x): ")
y = input("Введите значение для 'y' (например, 2 или y): ")
z = input("Введите значение для 'z' (например, 3 или z): ")

# Создаем универсальное множество Омега
omega = {x, y, z}
print(f"\nУниверсальное множество Ω (Омега): {omega}")

# Представляем функции выбора C1 и C2 в виде словарей.
# Ключ - это frozenset (неизменяемое множество), представляющий входное множество X.
# Значение - это set (множество), представляющий результат выбора C(X).
# Данные взяты с доски.

c1 = {
    frozenset({x}): {x},
    frozenset({y}): {y},
    frozenset({z}): {z},
    frozenset({x, y}): {x},
    frozenset({x, z}): {x},
    frozenset({y, z}): {z},
    frozenset({x, y, z}): {x}
}

c2 = {
    frozenset({x}): set(),  # set() - это пустое множество ∅
    frozenset({y}): {y},
    frozenset({z}): {z},
    frozenset({x, y}): {y},
    frozenset({x, z}): {z},
    frozenset({y, z}): {y},
    frozenset({x, y, z}): {x, y}
}

print("\nФункция выбора C1 определена.")
print("Функция выбора C2 определена.")


# --- ШАГ 2: Реализация логики проверки ---

def get_powerset(s):
    """Вспомогательная функция для получения всех подмножеств (булеана) множества s."""
    # itertools.chain.from_iterable "сплющивает" список списков в один
    # itertools.combinations(s, r) генерирует все комбинации длины r из s
    return list(itertools.chain.from_iterable(itertools.combinations(s, r) for r in range(len(s) + 1)))

def check_agreement_condition(choice_function, universal_set):
    """
    Проверяет функцию выбора на соответствие Условию Согласия.
    Формула: ∩ C(Xᵢ) ⊆ C(∪ Xᵢ) для любого семейства подмножеств {Xᵢ}.
    """
    # 1. Получаем все возможные подмножества из Омега
    all_subsets = get_powerset(universal_set)

    # frozenset нужен, т.к. элементы множества должны быть (неизменяемыми)
    # Мы преобразуем наши кортежи из get_powerset в frozenset
    all_subsets_fs = [frozenset(s) for s in all_subsets]

    # 2. Получаем все возможные "семьи" подмножеств.
    # Это булеан от булеана Омега.
    all_families = get_powerset(all_subsets_fs)

    # 3. Проверяем условие для каждой "семьи"
    for family in all_families:
        # Пропускаем пустую семью, для нее проверка не имеет смысла
        if not family:
            continue

        # --- Левая часть формулы: ∩ C(Xᵢ) ---
        # Сначала получаем список всех выборов для каждого множества в семье
        list_of_choices = [choice_function.get(subset, set()) for subset in family]

        # Находим их пересечение
        # Начинаем с копии первого выбора
        intersection_of_choices = list_of_choices[0].copy()
        # И последовательно пересекаем с остальными
        for choice in list_of_choices[1:]:
            intersection_of_choices.intersection_update(choice)

        # --- Правая часть формулы: C(∪ Xᵢ) ---
        # Находим объединение всех множеств Xᵢ в семье
        union_of_subsets = set()
        for subset in family:
            union_of_subsets.update(subset)

        # Делаем выбор из этого большого объединенного множества
        choice_of_union = choice_function.get(frozenset(union_of_subsets), set())

        # --- Проверка условия: Левая часть ⊆ Правая часть ---
        if not intersection_of_choices.issubset(choice_of_union):
            # Если условие нарушено, сообщаем об этом и прекращаем проверку
            print(f"\nНарушение найдено для семьи множеств: {[set(s) for s in family]}")
            print(f"  -> Пересечение выборов (левая часть): {intersection_of_choices}")
            print(f"  -> Объединение множеств: {union_of_subsets}")
            print(f"  -> Выбор из объединения (правая часть): {choice_of_union}")
            print(f"  -> Проверка: {intersection_of_choices} НЕ является подмножеством {choice_of_union}")
            return False

    # Если цикл завершился и нарушений не найдено, значит, условие выполняется
    return True


# --- ШАГ 3: Запуск проверки и вывод результатов ---

print("\n--- Проверка функции C1 ---")
result_c1 = check_agreement_condition(c1, omega)
if result_c1:
    print("\n✅ Результат для C1: Условие Согласия ВЫПОЛНЯЕТСЯ.")
else:
    print("\n❌ Результат для C1: Условие Согласия НЕ ВЫПОЛНЯЕТСЯ.")

print("\n--- Проверка функции C2 ---")
result_c2 = check_agreement_condition(c2, omega)
if result_c2:
    print("\n✅ Результат для C2: Условие Согласия ВЫПОЛНЯЕТСЯ.")
else:
    print("\n❌ Результат для C2: Условие Согласия НЕ ВЫПОЛНЯЕТСЯ.")