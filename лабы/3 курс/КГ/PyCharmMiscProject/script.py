from PIL import Image
import copy


def median_filter(image_matrix, window_size=3):
    height = len(image_matrix)
    width = len(image_matrix[0])
    # Создаем точную копию исходной матрицы, чтобы сохранить края.
    # Мы будем изменять только внутренние пиксели этой копии.
    result_matrix = copy.deepcopy(image_matrix)

    border = window_size // 2

    # Проходим ТОЛЬКО по внутренним пикселям, которые могут быть центром окна
    for y in range(border, height - border):
        for x in range(border, width - border):
            neighbors = []
            for i in range(-border, border + 1):
                for j in range(-border, border + 1):
                    neighbors.append(image_matrix[y + i][x + j])

            neighbors.sort()
            median_value = neighbors[len(neighbors) // 2]

            result_matrix[y][x] = median_value

    return result_matrix


def process_image(input_path, output_path, window_size=3):
    print(f"--- Обработка файла: {input_path} ---")
    print(f"Размер окна фильтра: {window_size}x{window_size}")

    try:
        image = Image.open(input_path).convert('L')
    except FileNotFoundError:
        print(f"ОШИБКА: Файл не найден! '{input_path}'")
        return

    width, height = image.size
    pixels = list(image.getdata())
    pixel_matrix = [pixels[i * width:(i + 1) * width] for i in range(height)]

    print("Применение медианного фильтра...")
    filtered_pixel_matrix = median_filter(pixel_matrix, window_size=window_size)
    print("Фильтрация завершена.")

    flat_pixel_list = [pixel for row in filtered_pixel_matrix for pixel in row]
    filtered_image = Image.new('L', (width, height))
    filtered_image.putdata(flat_pixel_list)
    filtered_image.save(output_path)
    print(f"Результат сохранен в файл: {output_path}\n")


# --- ГЛАВНАЯ ЧАСТЬ ПРОГРАММЫ ---
if __name__ == "__main__":
    FILTER_SIZE = 5

    process_image(
        input_path="original_bw_gauss.jpg",
        output_path="result_gaussian_filtered.png",
        window_size=FILTER_SIZE
    )

    process_image(
        input_path="original_bw_uniform.jpg",
        output_path="result_uniform_filtered.png",
        window_size=FILTER_SIZE
    )

    print("Работа программы завершена.")