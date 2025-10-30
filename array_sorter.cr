# Programa en Crystal que crea un array, lo ordena y guarda en un archivo con nombre aleatorio

# Crear un array con elementos
array = [64, 34, 25, 12, 22, 11, 90, 5, 77, 30]

puts "Array original: #{array}"

# Ordenar el array
sorted_array = array.sort

puts "Array ordenado: #{sorted_array}"

# Generar un nombre de archivo aleatorio
random_filename = "sorted_array_#{rand(1000000)}.txt"

# Guardar el array ordenado en el archivo
File.write(random_filename, sorted_array.join(", "))

puts "Array ordenado guardado en: #{random_filename}"