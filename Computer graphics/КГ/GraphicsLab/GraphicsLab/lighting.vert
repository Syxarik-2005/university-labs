#version 330 core
layout (location = 0) in vec3 aPos;
layout (location = 1) in vec3 aNormal;

out vec3 FragPos;
out vec3 Normal;

uniform mat4 model;
uniform mat4 view;
uniform mat4 projection;

void main()
{
   // ѕреобразуем позицию вершины в мировые координаты
   FragPos = vec3(model * vec4(aPos, 1.0));
   // ѕреобразуем вектор нормали в мировые координаты (с учетом неравномерного масштабировани€)
   Normal = mat3(transpose(inverse(model))) * aNormal;
   // –ассчитываем финальную позицию вершины на экране
   gl_Position = projection * view * vec4(FragPos, 1.0);
}

/* ≈го главна€ задача Ч вз€ть одну вершину и, умножив ее на матрицы Model, View, Projection (MVP), вычислить ее финальную позицию на экране.*/