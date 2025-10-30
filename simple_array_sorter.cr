# Programa en Crystal que crea un array pequeño, lo ordena y guarda en un archivo con nombre aleatorio

# Crear un array con pocos elementos para reducir uso de memoria
array = [64, 34, 25, 12]

# Ordenar el array
sorted_array = array.sort

# Generar un nombre de archivo aleatorio
random_filename = "sorted_array_#{rand(1000000)}.txt"

# Guardar el array ordenado en el archivo
File.write(random_filename, sorted_array.join(", "))