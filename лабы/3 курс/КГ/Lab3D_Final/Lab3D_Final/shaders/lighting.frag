#version 330 core
out vec4 FragColor;

in vec3 FragPos;
in vec3 Normal;
in vec2 TexCoords;

uniform vec3 lightPos;
uniform vec3 viewPos;
uniform vec3 lightColor;

uniform sampler2D u_Texture; // Наша текстура

void main()
{
   // Получаем цвет из текстуры по UV-координатам
   vec3 textureColor = texture(u_Texture, TexCoords).rgb;

   // Ambient (фоновое освещение, чтобы в тенях было не абсолютно черно)
   float ambientStrength = 0.4; // Сделаем немного ярче для текстур
   vec3 ambient = ambientStrength * lightColor;
 
   // Diffuse (рассеянное освещение)
   vec3 norm = normalize(Normal);
   vec3 lightDir = normalize(lightPos - FragPos);
   float diff = max(dot(norm, lightDir), 0.0);
   vec3 diffuse = diff * lightColor;

   // Итоговый цвет = (Освещение) * (Цвет из текстуры)
   vec3 result = (ambient + diffuse) * textureColor;
   FragColor = vec4(result, 1.0);
}