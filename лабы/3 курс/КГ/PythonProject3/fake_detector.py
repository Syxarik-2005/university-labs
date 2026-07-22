from PIL import Image, ImageChops, ImageEnhance
import os


def generate_ela(filename):
    """
    Создает ELA-изображение и сохраняет его.
    """
    if not os.path.exists(filename):
        print(f"❌ Файл {filename} не найден!")
        return

    print(f"🔄 Обрабатываю {filename}...")

    # 1. Открываем оригинал
    original = Image.open(filename).convert('RGB')

    # 2. Сохраняем временную копию с качеством 90%
    temp_filename = 'temp_ela.jpg'
    original.save(temp_filename, 'JPEG', quality=90)
    temporary = Image.open(temp_filename)

    # 3. Вычисляем разницу (Оригинал - Сжатая копия)
    diff = ImageChops.difference(original, temporary)

    # 4. Усиливаем яркость, чтобы разницу было видно глазом
    # Находим максимальную разницу в пикселях
    extrema = diff.getextrema()
    max_diff = max([ex[1] for ex in extrema])

    if max_diff == 0:
        max_diff = 1

    scale = 255.0 / max_diff
    ela_image = ImageEnhance.Brightness(diff).enhance(scale)

    # 5. Сохраняем результат
    output_filename = "ela_" + filename
    ela_image.save(output_filename)
    print(f"✅ Готово! Результат сохранен как: {output_filename}")

    # Удаляем временный файл
    os.remove(temp_filename)


# --- ЗАПУСК ---
print("--- ГЕНЕРАТОР ELA ДЛЯ ОТЧЕТА ---")
target_file = input("Введите имя файла (например, foto.jpg): ")
generate_ela(target_file)