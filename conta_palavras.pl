#!/usr/bin/perl
use strict;
use warnings;
use File::Temp qw(tempfile);

# Texto de exemplo para contar palavras
my $texto = "Este é um exemplo de texto para contar palavras. Este texto contém várias palavras repetidas e únicas. Vamos contar cada palavra no texto.";

# Cria um hash para armazenar a contagem de palavras
my %contagem_palavras;

# Remove pontuação e converte para minúsculas, depois divide em palavras
$texto =~ s/[^\w\s]//g;  # Remove pontuação
my @palavras = split /\s+/, lc($texto);

# Conta cada palavra
foreach my $palavra (@palavras) {
    if ($palavra ne '') {  # Ignora strings vazias
        $contagem_palavras{$palavra}++;
    }
}

# Cria um arquivo temporário com nome aleatório
my ($fh, $nome_arquivo) = tempfile(DIR => '/workspace', SUFFIX => '.txt', UNLINK => 0);
print "Arquivo de saída: $nome_arquivo\n";

# Escreve a contagem de palavras no arquivo
foreach my $palavra (sort keys %contagem_palavras) {
    print $fh "$palavra: $contagem_palavras{$palavra}\n";
}

close($fh);

print "Contagem de palavras salva no arquivo: $nome_arquivo\n";