# Define la variable para el nombre del ejecutable
EXECUTABLE := my_program

# Regla para guardar el nombre del ejecutable en un archivo con nombre aleatorio
.PHONY: save-random
save-random:
	@echo "$(EXECUTABLE)" > $$(mktemp ./exec.XXXXXX)