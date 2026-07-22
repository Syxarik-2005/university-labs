    from PIL import Image
    import copy

    class ImageProcessor:
        def __init__(self, image_path):
            try:
                image = Image.open(image_path).convert('L')
                self.width, self.height = image.size

                pixels = list(image.getdata())
                self.pixel_matrix = [pixels[i * self.width:(i + 1) * self.width] for i in range(self.height)]
                print(f"--- Изображение '{image_path}' успешно загружено ---")
            except FileNotFoundError:
                print(f"ОШИБКА: Файл не найден! '{image_path}'")
                self.pixel_matrix = None

        def apply_median_filter_and_save(self, output_path, window_size=3):
            if self.pixel_matrix is None:
                return

            print(f"Применение фильтра {window_size}x{window_size} и сохранение в '{output_path}'...")

            result_matrix = copy.deepcopy(self.pixel_matrix)
            border = window_size // 2

            for y in range(border, self.height - border):
                for x in range(border, self.width - border):
                    neighbors = []
                    for i in range(-border, border + 1):
                        for j in range(-border, border + 1):
                            neighbors.append(self.pixel_matrix[y + i][x + j])

                    neighbors.sort()
                    median_value = neighbors[len(neighbors) // 2]
                    result_matrix[y][x] = median_value


            # --- Сохранение результата
            flat_pixel_list = [pixel for row in result_matrix for pixel in row]
            filtered_image = Image.new('L', (self.width, self.height))
            filtered_image.putdata(flat_pixel_list)
            filtered_image.save(output_path)
            print(f"Результат успешно сохранен.\n")


    # --- ГЛАВНАЯ ЧАСТЬ ПРОГРАММЫ (ИНТЕРФЕЙС) ---
    if __name__ == "__main__":
        FILTER_SIZE = 5

        gauss_processor = ImageProcessor("original_bw_gauss.jpg")
        gauss_processor.apply_median_filter_and_save("result_gaussian_filtered.png", window_size=FILTER_SIZE)

        uniform_processor = ImageProcessor("original_bw_uniform.jpg")
        uniform_processor.apply_median_filter_and_save("result_uniform_filtered.png", window_size=FILTER_SIZE)
        print("Работа программы завершена.")