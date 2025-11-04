#!/usr/bin/perl
use strict;
use warnings;
use List::Util qw(shuffle);

# Crear un array de ejemplo
my @array = ('manzana', 'banana', 'cereza', 'dátil', 'frambuesa');

# Mostrar el array original
print "Array original: @array\n";

# Manipular el array: añadir un elemento
push @array, 'uva';

# Manipular el array: eliminar un elemento al azar
my $indice_eliminar = int(rand(@array));
my $elemento_eliminado = splice(@array, $indice_eliminar, 1);
print "Elemento eliminado: $elemento_eliminado\n";

# Manipular el array: ordenar alfabéticamente
@array = sort @array;

# Manipular el array: invertir el orden
@array = reverse @array;

# Mostrar el array modificado
print "Array modificado: @array\n";

# Generar un nombre de archivo aleatorio
my @caracteres = ('a'..'z', 'A'..'Z', '0'..'9');
my $nombre_archivo = join('', map { $caracteres[rand @caracteres] } 1..10) . '.txt';

# Guardar el array en el archivo
open(my $fh, '>', $nombre_archivo) or die "No se pudo abrir el archivo '$nombre_archivo': $!";
print $fh "Array manipulado:\n";
print $fh join(', ', @array);
print $fh "\n";
close($fh);

print "El array manipulado ha sido guardado en: $nombre_archivo\n";