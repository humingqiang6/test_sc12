// Variables para usar en las cadenas interpoladas
def name = "Groovy"
def version = 3.0
def feature = "interpolación de cadenas"
def randomValue = Math.random()

// Ejemplos de cadenas interpoladas en Groovy
def message1 = "Bienvenido a ${name} ${version}!"
def message2 = "${name} permite ${feature} fácilmente."
def message3 = "Un valor aleatorio generado es: ${randomValue}"
def message4 = "La suma de 5 + 3 es: ${5 + 3}"
def message5 = "Hoy es: ${new Date()}"

// Imprimir los mensajes
println message1
println message2
println message3
println message4
println message5

// Guardar en un archivo con nombre aleatorio
def randomFileName = "groovy_output_${System.currentTimeMillis()}.txt"
new File(randomFileName).withWriter('utf-8') { writer ->
    writer.writeLine message1
    writer.writeLine message2
    writer.writeLine message3
    writer.writeLine message4
    writer.writeLine message5
}

println "Archivo guardado como: ${randomFileName}"