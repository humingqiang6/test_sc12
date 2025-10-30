#!/usr/bin/perl
use strict;
use warnings;

# Array de ejemplo
my @array = ('manzana', 'banana', 'cereza', 'dátil', 'frambuesa');

print "Array original: @array\n";

# Manipulación del array
push @array, 'uva';  # Agregar un elemento al final
print "Después de agregar 'uva': @array\n";

unshift @array, 'kiwi';  # Agregar un elemento al principio
print "Después de agregar 'kiwi' al principio: @array\n";

pop @array;  # Eliminar el último elemento
print "Después de eliminar el último elemento: @array\n";

shift @array;  # Eliminar el primer elemento
print "Después de eliminar el primer elemento: @array\n";

# Invertir el array
@array = reverse @array;
print "Array invertido: @array\n";

# Ordenar alfabéticamente
@array = sort @array;
print "Array ordenado: @array\n";

# Seleccionar un nombre de archivo aleatorio
my @nombres_posibles = ('archivo1.txt', 'archivo2.txt', 'archivo3.txt', 'archivo4.txt', 'archivo5.txt');
my $nombre_aleatorio = $nombres_posibles[rand @nombres_posibles];

# Guardar el array en el archivo con nombre aleatorio
open my $fh, '>', $nombre_aleatorio or die "No se pudo abrir el archivo '$nombre_aleatorio': $!";
print $fh "Contenido del array:\n";
print $fh join("\n", @array);
print $fh "\n";
close $fh;

print "El array ha sido guardado en el archivo: $nombre_aleatorio\n";