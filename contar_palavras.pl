#!/usr/bin/perl
use strict;
use warnings;
use autodie;

# Texto de exemplo
my $texto = "Este é um exemplo de texto para contar palavras. 
Este texto contém várias palavras repetidas e únicas.
A contagem de palavras será feita usando um hash em Perl.";

# Hash para armazenar a contagem de palavras
my %contagem_palavras;

# Remover pontuação e converter para minúsculas
$texto =~ s/[[:punct:]]//g;
$texto = lc($texto);

# Dividir o texto em palavras
my @palavras = split(/\s+/, $texto);

# Contar as palavras
foreach my $palavra (@palavras) {
    if ($palavra) {  # Ignorar palavras vazias
        $contagem_palavras{$palavra}++;
    }
}

# Gerar nome de arquivo aleatório
my $nome_arquivo = "resultado_" . int(rand(10000)) . "_" . time() . ".txt";

# Abrir arquivo para escrita
open(my $fh, '>', $nome_arquivo);

# Escrever resultados no arquivo
print $fh "Contagem de palavras:\n";
print $fh "-" x 20 . "\n";
for my $palavra (sort keys %contagem_palavras) {
    print $fh "$palavra: $contagem_palavras{$palavra}\n";
}

close($fh);

print "Resultados salvos no arquivo: $nome_arquivo\n";

# Mostrar também no console
print "\nContagem de palavras (console):\n";
print "-" x 20 . "\n";
for my $palavra (sort keys %contagem_palavras) {
    print "$palavra: $contagem_palavras{$palavra}\n";
}