#version 330 core
out vec4 FragColor;

// Данные, приходящие из вершинного шейдера
in vec3 FragPos;
in vec3 Normal;

// Глобальные переменные (uniforms), которые мы задаем из C++
uniform vec3 lightPos; // позиция источника света
uniform vec3 viewPos;
uniform vec3 lightColor; //цвет света
uniform vec3 objectColor; // базовый цвет куба

void main()
{
   // 1. Ambient (Фоновое освещение)
   // Дает объекту базовый цвет, чтобы он не был абсолютно черным в тени.
   float ambientStrength = 0.2;
   vec3 ambient = ambientStrength * lightColor;
 
   // 2. Diffuse (Рассеянное освещение)
   // Имитирует то, как свет отражается от матовых поверхностей.
   // Яркость зависит от угла между нормалью и направлением света.
   vec3 norm = normalize(Normal);
   vec3 lightDir = normalize(lightPos - FragPos);
   float diff = max(dot(norm, lightDir), 0.0); // скалярное произведение
   vec3 diffuse = diff * lightColor;

   // Итоговый цвет = (Освещение) * (Цвет объекта)
   vec3 result = (ambient + diffuse) * objectColor;
   FragColor = vec4(result, 1.0);
}

/*Его задача — вычислить финальный цвет каждого пикселя, который покрывает наш объект. Именно здесь происходят расчеты освещения*/