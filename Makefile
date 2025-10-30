# Definición de la variable para el nombre del ejecutable
EXECUTABLE_NAME := my_program

# Regla para construir el ejecutable (ejemplo)
build:
	@echo "Compilando $(EXECUTABLE_NAME)"
	# Aquí iría la lógica para compilar el programa

# Regla para limpiar (opcional)
clean:
	@echo "Limpiando..."
	# Aquí iría la lógica para eliminar archivos generados